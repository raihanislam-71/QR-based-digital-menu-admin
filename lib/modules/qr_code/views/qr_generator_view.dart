import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../controllers/qr_generator_controller.dart';

class QrGeneratorView extends GetView<QrGeneratorController> {
  const QrGeneratorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QR Generator Screen',
            style: AppTextStyles.appBarTitleWhite),
        foregroundColor: AppColors.black,
        backgroundColor: AppColors.primaryBlue,
      ),
      backgroundColor: AppColors.scaffoldBg,
      body: ResponsiveHelper.centeredBody(
        context: context,
        maxWidth: 650,
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 70),
              SizedBox(
                width: ResponsiveHelper.formWidth(context),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const Text(
                      'Table Number : ',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                      child: TextField(
                        controller: controller.tableNumberController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          hintText: 'Enter Table Number',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: controller.onTableChanged,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 70),
              const Text(
                'Generate QR Code',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
              const SizedBox(height: 50),
              GetBuilder<QrGeneratorController>(
                id: QrGeneratorController.qrCardId,
                builder: (ctrl) => Column(
                  children: [
                    RepaintBoundary(
                      key: ctrl.qrKey,
                      child: Center(
                        child: Container(
                          width: 300,
                          height: 300,
                          padding:
                              const EdgeInsets.only(top: 20, left: 7, right: 7),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ctrl.qrData.isEmpty
                                    ? Container(
                                        color: AppColors.white,
                                        child: const Center(
                                          child: Text(
                                            'QR Code',
                                            style: AppTextStyles.sectionTitle,
                                          ),
                                        ),
                                      )
                                    : QrImageView(
                                        data: ctrl.qrData,
                                        version: QrVersions.auto,
                                        size: 250,
                                        padding: EdgeInsets.zero,
                                      ),
                                const SizedBox(height: 1),
                                if (ctrl.tableNumberController.text.isNotEmpty)
                                  Text(
                                    'Table = ${ctrl.tableNumberController.text}',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.black,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                    ElevatedButton.icon(
                      onPressed:
                          ctrl.qrData.isEmpty ? null : ctrl.shareQrCode,
                      icon: const Icon(Icons.share),
                      label: const Text('Share QR Code'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlueDark,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 15),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
