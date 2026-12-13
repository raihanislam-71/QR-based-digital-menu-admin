import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../config/api_endpoints.dart';

class CloudinaryService {
  CloudinaryService._();

  static Future<Map<String, dynamic>?> uploadImage({
    required FilePickerResult? filePickerResult,
    required String uploadPreset,
  }) async {
    if (filePickerResult == null || filePickerResult.files.isEmpty) {
      return null;
    }

    final uri = Uri.parse(ApiEndpoints.cloudinaryUploadUrl);
    final request = http.MultipartRequest('POST', uri);
    final file = filePickerResult.files.first;

    if (kIsWeb) {
      if (file.bytes == null) return null;
      request.files.add(
        http.MultipartFile.fromBytes('file', file.bytes!, filename: file.name),
      );
    } else {
      if (file.path == null) return null;
      request.files.add(
        await http.MultipartFile.fromPath('file', file.path!, filename: file.name),
      );
    }

    request.fields['upload_preset'] = uploadPreset;
    request.fields['resource_type'] = 'image';

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();
    debugPrint('Cloudinary upload status: ${response.statusCode}');

    if (response.statusCode == 200) {
      return jsonDecode(responseBody) as Map<String, dynamic>;
    }
    return null;
  }

  static Future<bool> deleteImage(String publicId) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final toSign =
        'public_id=$publicId&timestamp=$timestamp${ApiEndpoints.cloudinaryApiSecret}';
    final signature = sha1.convert(utf8.encode(toSign)).toString();

    final uri = Uri.parse(ApiEndpoints.cloudinaryDestroyUrl);
    final response = await http.post(
      uri,
      body: {
        'public_id': publicId,
        'timestamp': timestamp.toString(),
        'api_key': ApiEndpoints.cloudinaryApiKey,
        'signature': signature,
      },
    );

    if (response.statusCode == 200) {
      final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
      return responseBody['result'] == 'ok';
    }
    return false;
  }
}
