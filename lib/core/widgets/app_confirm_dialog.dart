import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppConfirmDialog {
  AppConfirmDialog._();

  static void show({
    required String title,
    required String content,
    String cancelText = 'No',
    String confirmText = 'Yes',
    required VoidCallback onConfirm,
  }) {
    Get.dialog(
      AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              onConfirm();
            },
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }
}
