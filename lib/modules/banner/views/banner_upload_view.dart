import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_custom_bar.dart';
import '../controllers/banner_controller.dart';

class BannerUploadView extends GetView<BannerController> {
  const BannerUploadView({super.key});

  Widget _buildImagePreview() {
    final fileData = controller.selectedFile?.files.first;
    if (fileData == null) {
      return const Center(child: Text('No file selected'));
    }
    if (kIsWeb) {
      return fileData.bytes != null
          ? Image.memory(fileData.bytes!, fit: BoxFit.cover)
          : const Center(child: Text('No bytes found'));
    }
    return fileData.path != null
        ? Image.file(File(fileData.path!), fit: BoxFit.cover)
        : const Center(child: Text('No path found'));
  }

  @override
  Widget build(BuildContext context) {
    final fileData = controller.selectedFile?.files.first;
    final labelStyle = const TextStyle(fontSize: 18, fontWeight: FontWeight.bold);

    return Scaffold(
      appBar: const AppCustomBar(
        title: 'Upload Screen',
        leadingIcon: Icons.cloud_upload_rounded,
      ),
      backgroundColor: AppColors.scaffoldBg,
      body: ResponsiveHelper.centeredBody(
        context: context,
        maxWidth: 600,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 5, left: 20, right: 20),
          child: Column(
            children: [
              Container(
                width: 400,
                height: 250,
                decoration: BoxDecoration(
                  color: AppColors.lightBlueBox,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _buildImagePreview(),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: controller.nameController,
                decoration: InputDecoration(label: Text('Name', style: labelStyle)),
              ),
              const SizedBox(height: 15),
              TextFormField(
                readOnly: true,
                initialValue: fileData?.extension ?? '',
                decoration:
                    InputDecoration(label: Text('Extension', style: labelStyle)),
              ),
              const SizedBox(height: 15),
              TextFormField(
                readOnly: true,
                initialValue: fileData != null
                    ? '${(fileData.size / (1024 * 1024)).toStringAsFixed(2)} MB'
                    : '0 MB',
                decoration: InputDecoration(label: Text('Size', style: labelStyle)),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondaryBtnBg,
                        foregroundColor: AppColors.couponCardBg,
                      ),
                      onPressed: () => Get.back(),
                      child: const Text('Cancle', style: AppTextStyles.buttonBlack),
                    ),
                  ),
                  const SizedBox(width: 30),
                  Expanded(
                    child: Obx(
                      () => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryOrange,
                          foregroundColor: AppColors.white,
                        ),
                        onPressed: controller.isUploading.value
                            ? null
                            : controller.uploadBanner,
                        child: controller.isUploading.value
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.white,
                                ),
                              )
                            : const Text('Upload', style: AppTextStyles.buttonWhite),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
