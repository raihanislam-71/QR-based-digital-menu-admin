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

  ({IconData icon, Color bg, Color fg}) _typeChipStyle(String type) {
    final upper = type.toUpperCase();
    if (upper.contains('EID')) {
      return (
        icon: Icons.card_giftcard,
        bg: const Color(0xFFF6E3CE),
        fg: const Color(0xFFB45309),
      );
    }
    if (upper.contains('SPECIAL')) {
      return (
        icon: Icons.star,
        bg: const Color(0xFFF6E3CE),
        fg: const Color(0xFFB45309),
      );
    }
    if (upper.contains('NEW')) {
      return (
        icon: Icons.person,
        bg: const Color(0xFFD6ECE1),
        fg: const Color(0xFF1B5E20),
      );
    }
    if (upper.contains('REGULAR')) {
      return (
        icon: Icons.restaurant,
        bg: const Color(0xFFDCEFD8),
        fg: const Color(0xFF1B5E20),
      );
    }
    return (
      icon: Icons.star,
      bg: const Color(0xFFDCEFD8),
      fg: const Color(0xFF1B5E20),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusInfo = coupon.liveStatus;
    final typeStyle = _typeChipStyle(coupon.couponType);

    return GestureDetector(
      onLongPress: onLongPress,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.couponLightCardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.couponLightCardBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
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
                    color: AppColors.couponTitleDark,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                const Icon(
                  Icons.confirmation_num_outlined,
                  color: AppColors.couponTitleDark,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              coupon.discountType == 'Amount'
                  ? '${coupon.discountValue} Tk Discount'
                  : '${coupon.discountValue} % OFF',
              style: const TextStyle(
                color: AppColors.couponCardBg,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                CouponChip(
                  label: coupon.couponType,
                  bgColor: typeStyle.bg,
                  textColor: typeStyle.fg,
                  icon: typeStyle.icon,
                ),
                CouponChip(
                  label: statusInfo.text,
                  bgColor: statusInfo.bgColor,
                  textColor: statusInfo.textColor,
                  icon: Icons.bolt,
                ),
                CouponChip(
                  label: 'Limit: ${coupon.perUserLimit} Use',
                  bgColor: const Color(0xFFFAEBCC),
                  textColor: const Color(0xFF8D5516),
                  icon: Icons.access_time,
                ),
                CouponChip(
                  label: coupon.remainingDaysText,
                  bgColor: AppColors.chipExpiredBg,
                  textColor: AppColors.chipExpiredText,
                  icon: Icons.calendar_today,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
