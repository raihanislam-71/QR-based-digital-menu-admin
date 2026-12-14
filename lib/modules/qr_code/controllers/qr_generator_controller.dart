import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/config/api_endpoints.dart';

class QrGeneratorController extends GetxController {
  static const String qrCardId = 'qr_code_card';

  final GlobalKey qrKey = GlobalKey();
  final TextEditingController tableNumberController = TextEditingController();
  String qrData = '';

  void onTableChanged(String value) {
    qrData = value.isNotEmpty ? '${ApiEndpoints.menuBaseUrl}$value' : '';
    update([qrCardId]);
  }

  Future<void> shareQrCode() async {
    try {
      final boundary =
          qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      final Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getTemporaryDirectory();
      final imageFile = await File(
        '${directory.path}/qr_table${tableNumberController.text}.png',
      ).create();
      await imageFile.writeAsBytes(pngBytes);

      await Share.shareXFiles(
        [XFile(imageFile.path)],
        text: 'table ${tableNumberController.text} QR code',
      );
    } catch (e) {
      debugPrint('Error sharing QR code: $e');
    }
  }

  @override
  void onClose() {
    tableNumberController.dispose();
    super.onClose();
  }
}
