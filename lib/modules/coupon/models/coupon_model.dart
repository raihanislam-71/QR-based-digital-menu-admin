import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../../core/config/app_colors.dart';

class CouponStatusInfo {
  final String text;
  final Color bgColor;
  final Color textColor;

  const CouponStatusInfo({
    required this.text,
    required this.bgColor,
    required this.textColor,
  });
}

class CouponModel {
  final String docId;
  final String couponCode;
  final String couponType;
  final String discountType;
  final dynamic discountValue;
  final dynamic perUserLimit;
  final Timestamp? startDate;
  final Timestamp? endDate;
  final bool status;

  CouponModel({
    required this.docId,
    required this.couponCode,
    required this.couponType,
    required this.discountType,
    required this.discountValue,
    required this.perUserLimit,
    this.startDate,
    this.endDate,
    required this.status,
  });

  factory CouponModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CouponModel(
      docId: doc.id,
      couponCode: data['couponCode'] ?? 'CODE',
      couponType: data['couponType'] ?? 'All User',
      discountType: data['discountType'] ?? 'Amount',
      discountValue: data['discountValue'] ?? 0,
      perUserLimit: data['perUserLimit'] ?? 0,
      startDate: data['startDate'] as Timestamp?,
      endDate: data['endDate'] as Timestamp?,
      status: data['status'] ?? true,
    );
  }

  CouponStatusInfo get liveStatus {
    if (!status) {
      return CouponStatusInfo(
        text: 'INACTIVE',
        bgColor: AppColors.chipInactiveBg,
        textColor: AppColors.red,
      );
    }
    if (startDate == null || endDate == null) {
      return const CouponStatusInfo(
        text: 'ACTIVE',
        bgColor: AppColors.chipActiveBg,
        textColor: AppColors.chipActiveText,
      );
    }

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final start = startDate!.toDate();
    final startOnly = DateTime(start.year, start.month, start.day);
    final end = endDate!.toDate();
    final endOnly = DateTime(end.year, end.month, end.day);

    if (today.isBefore(startOnly)) {
      return const CouponStatusInfo(
        text: 'UPCOMING',
        bgColor: AppColors.chipAllUserBg,
        textColor: AppColors.chipAllUserText,
      );
    } else if (today.isAfter(endOnly)) {
      return const CouponStatusInfo(
        text: 'EXPIRED',
        bgColor: AppColors.chipExpiredBg,
        textColor: AppColors.chipExpiredText,
      );
    }
    return const CouponStatusInfo(
      text: 'ACTIVE',
      bgColor: AppColors.chipActiveBg,
      textColor: AppColors.chipActiveText,
    );
  }

  String get remainingDaysText {
    if (endDate == null) return 'No LIMIT';
    try {
      final expiry = endDate!.toDate();
      final now = DateTime.now();
      final expiryOnly = DateTime(expiry.year, expiry.month, expiry.day);
      final nowOnly = DateTime(now.year, now.month, now.day);
      final diff = expiryOnly.difference(nowOnly);

      if (diff.isNegative) return 'EXPIRED';
      if (diff.inDays == 0) return 'EXPIRES TODAY';
      if (diff.inDays == 1) return '1 DAY LEFT';
      return '${diff.inDays} DAYS LEFT';
    } catch (_) {
      return 'N/A';
    }
  }
}
