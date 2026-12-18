import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color seedColor = Colors.orangeAccent;
  static const Color primaryOrange = Color(0xFFFF9100); // orangeAccent.shade400
  static const Color fabOrange = Color(0xFFFFAB40); // softer orangeAccent.shade200
  static const Color secondaryBtnBg = Color(0xFFE0E0E0);
  static const Color scaffoldBg = Color(0xFFFCFAF5); // lighter warm cream
  static const Color lightGreyBg = Color(0xFFFAFAFA); // grey.shade50
  static const Color formBg = Color(0xFFF5F5F5); // grey.shade100
  static const Color placeholderBg = Color(0xFFEEEEEE); // grey.shade200

  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static Color greyText = Colors.grey.shade600;
  static Color darkGreyText = Colors.grey.shade700;

  static Color primaryBlue = Colors.blue.shade300;
  static Color primaryBlueDark = Colors.blue.shade400;
  static Color lightBlueBtn = Colors.blue.shade200;
  static Color lightBlueBox = Colors.blue.shade100;
  static Color lightBlueAppBar = Colors.lightBlue.shade300;
  static Color avatarBg = Colors.blueGrey.shade200;

  static Color orangeAppBar = Colors.orangeAccent.shade400;
  static Color orangeFab = Colors.orangeAccent.shade200;
  static const Color orange = Colors.orange;
  static const Color orangeAccent = Colors.orangeAccent;

  static const Color green = Colors.green;
  static const Color red = Colors.red;
  static const Color redAccent = Colors.redAccent;
  static Color redError = Colors.red.shade400;
  static const Color amber = Colors.amber;

  // Order status card colors
  static const Color pendingCardBg = Color.fromARGB(255, 250, 249, 232);
  static const Color acceptedCardBg = Color.fromARGB(255, 214, 240, 217);

  // Coupon colors
  static const Color couponCardBg = Color(0xFF212121);
  static const Color couponLightCardBg = Color(0xFFFAF8F2);
  static const Color couponLightCardBorder = Color(0xFFE6E1D6);
  static const Color couponTitleDark = Color(0xFF1B3B2B);
  static const Color couponCodeText = Color(0xFF8C9EFF);
  static const Color chipAllUserBg = Color(0xFFE8EAF6);
  static const Color chipAllUserText = Color(0xFF3F51B5);
  static const Color chipActiveBg = Color(0xFFE8F5E9);
  static const Color chipActiveText = Color(0xFF2E7D32);
  static const Color chipExpiredBg = Color(0xFFFFEBEE);
  static const Color chipExpiredText = Color(0xFFB71C1C);
  static const Color chipLimitBg = Color(0xFFFFF3E0);
  static const Color chipLimitText = Color(0xFFE65100);
  static Color chipInactiveBg = Colors.red.shade50;
}
