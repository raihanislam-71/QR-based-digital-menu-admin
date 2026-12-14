import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/app_snackbar.dart';
import '../services/banner_service.dart';

class BannerController extends GetxController {
  final BannerService _bannerService = BannerService();

  FilePickerResult? selectedFile;
  final TextEditingController nameController = TextEditingController();
  final RxBool isUploading = false.obs;

  Stream<QuerySnapshot> get bannersStream => _bannerService.readBannerData();

  Future<void> pickAndOpenUpload() async {
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      withData: true,
    );
    if (result != null) {
      selectedFile = result;
      nameController.text = result.files.first.name;
      Get.toNamed(AppRoutes.bannerUpload);
    }
  }

  Future<void> uploadBanner() async {
    isUploading.value = true;
    final success = await _bannerService.uploadBanner(
      selectedFile,
      nameController.text,
    );
    isUploading.value = false;

    if (success) {
      Get.back();
      AppSnackbar.showSuccess('File Uploadad Seccessfully.');
    } else {
      AppSnackbar.showError('Cannot upload your file.');
    }
  }

  Future<void> deleteBanner(String docId, String publicId) async {
    final success = await _bannerService.deleteBannerData(docId, publicId);
    if (success) {
      AppSnackbar.showSuccess('File deleted');
    } else {
      AppSnackbar.showError('Error in deleting file.');
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
