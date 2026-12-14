import 'package:flutter/material.dart';

class ResponsiveHelper {
  ResponsiveHelper._();

  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < mobileBreakpoint;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  static bool isDesktopOrWeb(BuildContext context) =>
      MediaQuery.of(context).size.width >= tabletBreakpoint;

  static int gridCrossAxisCount(BuildContext context) {
    if (isDesktopOrWeb(context)) return 4;
    if (isTablet(context)) return 3;
    return 2;
  }

  static double formWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (isDesktopOrWeb(context)) return 500;
    if (isTablet(context)) return width * 0.7;
    return width * 0.9;
  }

  static Widget centeredBody({
    required BuildContext context,
    required Widget child,
    double maxWidth = 900,
  }) {
    if (isMobile(context)) return child;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
