import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_custom_bar.dart';
import '../controllers/coupon_controller.dart';
import '../widgets/coupon_form_fields.dart';

class CouponAddView extends StatelessWidget {
  const CouponAddView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppCustomBar(
        title: 'Coupon add',
        leadingIcon: Icons.local_offer_rounded,
      ),
      backgroundColor: AppColors.scaffoldBg,
      body: ResponsiveHelper.centeredBody(
        context: context,
        maxWidth: 650,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GetBuilder<CouponController>(
              id: CouponController.formId,
              builder: (controller) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  CouponFormFields(controller: controller),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.secondaryBtnBg,
                            foregroundColor: AppColors.couponCardBg,
                          ),
                          onPressed: controller.clearForm,
                          child: const Text('Cancel',
                              style: AppTextStyles.buttonBlack),
                        ),
                      ),
                      const SizedBox(width: 50),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryOrange,
                            foregroundColor: AppColors.white,
                          ),
                          onPressed: controller.uploadCoupon,
                          child: const Text('Upload',
                              style: AppTextStyles.buttonWhite),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
