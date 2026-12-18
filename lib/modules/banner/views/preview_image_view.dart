import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/widgets/app_custom_bar.dart';

class PreviewImageView extends StatelessWidget {
  const PreviewImageView({super.key});

  @override
  Widget build(BuildContext context) {
    final String url = (Get.arguments as String?) ?? '';

    return Scaffold(
      appBar: const AppCustomBar(
        title: 'Preview Image',
        leadingIcon: Icons.image_rounded,
      ),
      backgroundColor: AppColors.scaffoldBg,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Center(
          child: Image.network(url, fit: BoxFit.fill),
        ),
      ),
    );
  }
}
