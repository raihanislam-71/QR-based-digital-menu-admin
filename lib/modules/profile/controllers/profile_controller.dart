import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../auth/services/auth_service.dart';

class ProfileController extends GetxController {
  final AuthService _authService = AuthService();

  Future<void> signOut() async {
    await _authService.logout();
    Get.offAllNamed(AppRoutes.login);
  }

  void handleMenuTap(String title) {
    if (title == 'Coupon Add') {
      Get.toNamed(AppRoutes.couponAdd);
    }
  }
}
