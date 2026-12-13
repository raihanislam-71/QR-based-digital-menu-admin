import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_text_styles.dart';
import '../../banner/views/banner_view.dart';
import '../../coupon/views/coupon_view.dart';
import '../../dashboard/views/dashboard_view.dart';
import '../../menu/views/menu_item_view.dart';
import '../../qr_code/views/qr_generator_view.dart';
import '../controllers/navigation_controller.dart';

class NavigationView extends StatelessWidget {
  const NavigationView({super.key});

  static const List<Widget> _screens = [
    BannerView(),
    MenuItemView(),
    DashboardView(),
    CouponView(),
    QrGeneratorView(),
  ];

  Widget _navItem(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28),
          Text(label, style: AppTextStyles.navLabel),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      _navItem(Icons.photo, 'Banner'),
      _navItem(Icons.assignment, 'Menu'),
      _navItem(Icons.home, 'Home'),
      _navItem(Icons.confirmation_num_outlined, 'Coupon'),
      _navItem(Icons.qr_code, 'QR'),
    ];

    return GetBuilder<NavigationController>(
      id: NavigationController.navId,
      builder: (controller) {
        return Scaffold(
          extendBody: true,
          body: _screens[controller.currentIndex],
          bottomNavigationBar: CurvedNavigationBar(
            backgroundColor: Colors.transparent,
            animationCurve: Curves.easeInOut,
            animationDuration: const Duration(milliseconds: 300),
            height: 60,
            index: controller.currentIndex,
            items: items,
            onTap: controller.changeTab,
          ),
        );
      },
    );
  }
}
