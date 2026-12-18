import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class AppPrimaryFab extends StatelessWidget {
  final VoidCallback onPressed;
  final String? label;
  final IconData icon;

  const AppPrimaryFab({
    super.key,
    required this.onPressed,
    this.label,
    this.icon = Icons.add,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );

    if (label != null) {
      return FloatingActionButton.extended(
        backgroundColor: AppColors.primaryOrange,
        foregroundColor: AppColors.white,
        elevation: 4,
        shape: shape,
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(
          label!,
          style: const TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }

    return FloatingActionButton(
      backgroundColor: AppColors.primaryOrange,
      foregroundColor: AppColors.white,
      elevation: 4,
      shape: shape,
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}
