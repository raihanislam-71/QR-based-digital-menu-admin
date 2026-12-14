import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle appBarTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle appBarTitleWhite = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );

  static const TextStyle authHeading = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle cardTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle bodyBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bodyMuted = TextStyle(
    fontSize: 13,
    color: AppColors.greyText,
  );

  static const TextStyle buttonWhite = TextStyle(
    fontSize: 18,
    color: AppColors.white,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle buttonBlack = TextStyle(
    fontSize: 18,
    color: AppColors.black,
  );

  static const TextStyle navLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.bold,
  );
}
