import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/app_snackbar.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();

  final loginFormKey = GlobalKey<FormState>();
  final signupFormKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final RxBool isLoading = false.obs;

  Future<void> checkUserStatus() async {
    final loggedIn = await _authService.isLoggedIn();
    if (loggedIn) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }

  Future<void> login() async {
    if (!(loginFormKey.currentState?.validate() ?? false)) return;

    isLoading.value = true;
    final result = await _authService.loginWithEmail(
      emailController.text,
      passwordController.text,
    );
    isLoading.value = false;

    if (result == 'Login Successful') {
      AppSnackbar.showSuccess('Login Successful');
      Get.offAllNamed(AppRoutes.home);
    } else {
      AppSnackbar.showError(result);
    }
  }

  Future<void> signup() async {
    if (!(signupFormKey.currentState?.validate() ?? false)) return;

    isLoading.value = true;
    final result = await _authService.createAccountWithEmail(
      emailController.text,
      passwordController.text,
    );
    isLoading.value = false;

    if (result == 'Account Created') {
      AppSnackbar.showSuccess('Account Created');
      Get.offAllNamed(AppRoutes.home);
    } else {
      AppSnackbar.showError(result);
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
