import 'package:get/get.dart';
import '../../modules/auth/bindings/auth_binding.dart';
import '../../modules/auth/views/check_user_view.dart';
import '../../modules/auth/views/login_view.dart';
import '../../modules/auth/views/signup_view.dart';
import '../../modules/banner/bindings/banner_binding.dart';
import '../../modules/banner/views/banner_upload_view.dart';
import '../../modules/banner/views/preview_image_view.dart';
import '../../modules/coupon/bindings/coupon_binding.dart';
import '../../modules/coupon/views/coupon_add_view.dart';
import '../../modules/menu/bindings/menu_binding.dart';
import '../../modules/menu/views/menu_upload_view.dart';
import '../../modules/navigation/bindings/navigation_binding.dart';
import '../../modules/navigation/views/navigation_view.dart';
import '../../modules/qr_code/views/download_app_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.checkUser,
      page: () => const CheckUserView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const NavigationView(),
      binding: NavigationBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.bannerUpload,
      page: () => const BannerUploadView(),
      binding: BannerBinding(),
    ),
    GetPage(
      name: AppRoutes.bannerPreview,
      page: () => const PreviewImageView(),
    ),
    GetPage(
      name: AppRoutes.menuUpload,
      page: () => const MenuUploadView(),
      binding: MenuBinding(),
    ),
    GetPage(
      name: AppRoutes.couponAdd,
      page: () => const CouponAddView(),
      binding: CouponBinding(),
    ),
    GetPage(
      name: AppRoutes.downloadApp,
      page: () => const DownloadAppView(),
    ),
  ];
}
