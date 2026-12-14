import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import '../../../core/config/api_endpoints.dart';
import '../../../core/services/cloudinary_service.dart';

class BannerService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> readBannerData() {
    return _firestore
        .collection(ApiEndpoints.bannersCollection)
        .orderBy('created_at', descending: true)
        .snapshots();
  }

  Future<bool> uploadBanner(
    FilePickerResult? filePickerResult,
    String customName,
  ) async {
    final jsonResponse = await CloudinaryService.uploadImage(
      filePickerResult: filePickerResult,
      uploadPreset: ApiEndpoints.bannerUploadPreset,
    );
    if (jsonResponse == null) return false;

    final file = filePickerResult!.files.first;
    await _firestore.collection(ApiEndpoints.bannersCollection).doc().set({
      'name': customName,
      'public_id': jsonResponse['public_id'],
      'extension': file.extension,
      'size': jsonResponse['bytes'].toString(),
      'url': jsonResponse['secure_url'],
      'created_at': FieldValue.serverTimestamp(),
    });
    return true;
  }

  Future<bool> deleteBannerData(String docId, String publicId) async {
    try {
      final result = await CloudinaryService.deleteImage(publicId);
      if (result) {
        await _firestore
            .collection(ApiEndpoints.bannersCollection)
            .doc(docId)
            .delete();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error deleting banner: $e');
      return false;
    }
  }
}
