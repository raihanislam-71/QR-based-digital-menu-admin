/*
import 'dart:typed_data';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanCodeScreen extends StatefulWidget {
  const ScanCodeScreen({super.key});

  @override
  State<ScanCodeScreen> createState() => _ScanCodeScreenState();
}

class _ScanCodeScreenState extends State<ScanCodeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan QR Code"),
        actions: [
          IconButton(onPressed: (){

          }, icon: const Icon(Icons.qr_code_2)),
        ],
      ),
      body: MobileScanner(
        controller: MobileScannerController(
          detectionSpeed: DetectionSpeed.noDuplicates,
          returnImage: true,
        ),
        onDetect: (capture){
          final List<Barcode> barcodes = capture.barcodes;
          final Uint8List? image = capture.image;
          for (final barcode in barcodes){
            print("Barcode found! ${barcode.rawValue}");
          }

          if(image != null){
            showDialog(context: context, builder: (context){
              return AlertDialog(
                title: Text(barcodes.first.rawValue ?? ""),
                content: Image(image: MemoryImage(image)),
              );
            });
          }

        },
      ),
    );
  }
}
*/
