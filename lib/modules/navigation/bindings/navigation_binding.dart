import 'package:get/get.dart';
import '../../banner/controllers/banner_controller.dart';
import '../../coupon/controllers/coupon_controller.dart';
import '../../dashboard/controllers/dashboard_controller.dart';
import '../../menu/controllers/menu_controller.dart';
import '../../qr_code/controllers/qr_generator_controller.dart';
import '../controllers/navigation_controller.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavigationController>(() => NavigationController());
    Get.lazyPut<BannerController>(() => BannerController());
    Get.lazyPut<MenuItemController>(() => MenuItemController());
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<CouponController>(() => CouponController());
    Get.lazyPut<QrGeneratorController>(() => QrGeneratorController());
  }
}
