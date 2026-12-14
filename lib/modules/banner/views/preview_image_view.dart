import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';

class PreviewImageView extends StatelessWidget {
  const PreviewImageView({super.key});

  @override
  Widget build(BuildContext context) {
    final String url = (Get.arguments as String?) ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Preview Image', style: AppTextStyles.appBarTitle),
        backgroundColor: AppColors.formBg,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Center(
          child: Image.network(url, fit: BoxFit.fill),
        ),
      ),
    );
  }
}
