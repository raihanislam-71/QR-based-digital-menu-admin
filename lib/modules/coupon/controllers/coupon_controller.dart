import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_snackbar.dart';
import '../services/coupon_service.dart';

class CouponController extends GetxController {
  static const String formId = 'coupon_form';

  final CouponService _couponService = CouponService();

  final nameController = TextEditingController();
  final typeController = TextEditingController();
  final codeController = TextEditingController();
  final totalLimitController = TextEditingController();
  final perUserLimitController = TextEditingController();
  final minOrderController = TextEditingController();
  final startController = TextEditingController();
  final endController = TextEditingController();
  final discountValueController = TextEditingController();

  String selectedDiscountType = 'Amount';
  String selectedMinOrderType = 'Amount';
  DateTime? rawStartDate;
  DateTime? rawEndDate;

  Stream<QuerySnapshot> get couponsStream => _couponService.readCoupons();

  void setDiscountType(String value) {
    selectedDiscountType = value;
    update([formId]);
  }

  void setMinOrderType(String value) {
    selectedMinOrderType = value;
    update([formId]);
  }

  Future<void> pickStartDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2040),
    );
    if (picked != null) {
      rawStartDate = picked;
      startController.text = '${picked.day}/${picked.month}/${picked.year}';
      update([formId]);
    }
  }

  Future<void> pickEndDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2040),
    );
    if (picked != null) {
      rawEndDate = picked;
      endController.text = '${picked.day}/${picked.month}/${picked.year}';
      update([formId]);
    }
  }

  Future<void> deleteCoupon(String docId) async {
    try {
      await _couponService.deleteCoupon(docId);
      AppSnackbar.showSuccess('Coupon deleted successfully');
    } catch (e) {
      debugPrint('Delete Error: $e');
      AppSnackbar.showError('Failed to delete coupon');
    }
  }

  Future<void> uploadCoupon() async {
    if (nameController.text.isEmpty ||
        typeController.text.isEmpty ||
        codeController.text.isEmpty ||
        discountValueController.text.isEmpty ||
        totalLimitController.text.isEmpty ||
        perUserLimitController.text.isEmpty ||
        minOrderController.text.isEmpty ||
        startController.text.isEmpty ||
        endController.text.isEmpty) {
      AppSnackbar.showError('Please fill all');
      return;
    }

    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      final couponData = {
        'couponName': nameController.text,
        'couponType': typeController.text,
        'couponCode': codeController.text.trim().toUpperCase(),
        'discountType': selectedDiscountType,
        'discountValue': double.tryParse(discountValueController.text) ?? 0,
        'minOrderType': selectedMinOrderType,
        'minOrderValue': int.tryParse(minOrderController.text) ?? 0,
        'totalLimit': int.tryParse(totalLimitController.text) ?? 0,
        'perUserLimit': int.tryParse(perUserLimitController.text) ?? 0,
        'minOrder': int.tryParse(minOrderController.text) ?? 0,
        'startDate': rawStartDate,
        'endDate': rawEndDate,
        'status': true,
        'createdAt': FieldValue.serverTimestamp(),
      };

      final conditionText = selectedMinOrderType == 'Amount'
          ? 'Place an order of minimum ${minOrderController.text} Tk'
          : 'complete at least ${minOrderController.text} orders';

      final discountText = selectedDiscountType == 'Amount'
          ? 'a flat discount of ${discountValueController.text} Tk'
          : 'a ${discountValueController.text} % OFF discount';

      final title = '🎁 New Offer ${nameController.text}';
      final body =
          'Starting from ${startController.text}, if you just $conditionText, you will get $discountText coupon! It will be automatically claimed to your account.';

      await _couponService.addCouponAndNotify(
        couponData: couponData,
        notificationTitle: title,
        notificationBody: body,
      );

      Get.back();
      AppSnackbar.showSuccess('Coupon Uploaded & Offer Announced!');
      clearForm();
    } catch (e) {
      Get.back();
      AppSnackbar.showError('Error: $e');
    }
  }

  void clearForm() {
    nameController.clear();
    typeController.clear();
    codeController.clear();
    discountValueController.clear();
    totalLimitController.clear();
    perUserLimitController.clear();
    minOrderController.clear();
    startController.clear();
    endController.clear();
    rawStartDate = null;
    rawEndDate = null;
    update([formId]);
  }

  @override
  void onClose() {
    nameController.dispose();
    typeController.dispose();
    codeController.dispose();
    totalLimitController.dispose();
    perUserLimitController.dispose();
    minOrderController.dispose();
    startController.dispose();
    endController.dispose();
    discountValueController.dispose();
    super.onClose();
  }
}
