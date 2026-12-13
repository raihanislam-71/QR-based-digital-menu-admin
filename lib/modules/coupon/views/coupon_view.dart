import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../controllers/coupon_controller.dart';
import '../models/coupon_model.dart';
import '../widgets/coupon_card.dart';

class CouponView extends GetView<CouponController> {
  const CouponView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coupon offer', style: AppTextStyles.appBarTitleWhite),
        foregroundColor: AppColors.black,
        backgroundColor: AppColors.lightBlueAppBar,
      ),
      backgroundColor: AppColors.lightGreyBg,
      body: ResponsiveHelper.centeredBody(
        context: context,
        child: Stack(
          children: [
            StreamBuilder<QuerySnapshot>(
              stream: controller.couponsStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(
                    child: Text(
                      'No active coupons found.',
                      style: TextStyle(color: AppColors.grey),
                    ),
                  );
                }

                final docs = snapshot.data!.docs;
                return ListView.builder(
                  padding: const EdgeInsets.only(top: 10, bottom: 100),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final coupon = CouponModel.fromFirestore(docs[index]);
                    return CouponCard(
                      coupon: coupon,
                      onLongPress: () => AppConfirmDialog.show(
                        title: 'Delete Coupon?',
                        content:
                            'Are you sure yo want to permanently remove this coupon',
                        cancelText: 'Cancel',
                        confirmText: 'Confirm',
                        onConfirm: () => controller.deleteCoupon(coupon.docId),
                      ),
                    );
                  },
                );
              },
            ),
            Positioned(
              bottom: 100,
              right: 30,
              child: FloatingActionButton.extended(
                backgroundColor: AppColors.primaryBlue,
                onPressed: () => Get.toNamed(AppRoutes.couponAdd),
                icon: const Icon(Icons.add, color: AppColors.white),
                label: const Text(
                  'Add New',
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
