import 'package:flutter/material.dart';
import '../../../core/config/app_colors.dart';
import '../models/coupon_model.dart';
import 'coupon_chip.dart';

class CouponCard extends StatelessWidget {
  final CouponModel coupon;
  final VoidCallback onLongPress;

  const CouponCard({
    super.key,
    required this.coupon,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final statusInfo = coupon.liveStatus;

    return GestureDetector(
      onLongPress: onLongPress,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.couponCardBg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  coupon.couponCode,
                  style: const TextStyle(
                    color: AppColors.couponCodeText,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const Icon(
                  Icons.confirmation_num_outlined,
                  color: Colors.white30,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              coupon.discountType == 'Amount'
                  ? '${coupon.discountValue} Tk Discount'
                  : '${coupon.discountValue} % OFF',
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 15),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                CouponChip(
                  label: coupon.couponType,
                  bgColor: AppColors.chipAllUserBg,
                  textColor: AppColors.chipAllUserText,
                ),
                CouponChip(
                  label: statusInfo.text,
                  bgColor: statusInfo.bgColor,
                  textColor: statusInfo.textColor,
                ),
                CouponChip(
                  label: 'Limit: ${coupon.perUserLimit} Use',
                  bgColor: AppColors.chipLimitBg,
                  textColor: AppColors.chipLimitText,
                ),
                CouponChip(
                  label: coupon.remainingDaysText,
                  bgColor: AppColors.chipExpiredBg,
                  textColor: AppColors.chipExpiredText,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
