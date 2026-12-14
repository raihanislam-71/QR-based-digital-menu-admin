import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class CheckUserView extends StatefulWidget {
  const CheckUserView({super.key});

  @override
  State<CheckUserView> createState() => _CheckUserViewState();
}

class _CheckUserViewState extends State<CheckUserView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => Get.find<AuthController>().checkUserStatus());
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
