import 'package:flutter/material.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/widgets/labeled_text_field.dart';
import '../controllers/coupon_controller.dart';

class CouponFormFields extends StatelessWidget {
  final CouponController controller;

  const CouponFormFields({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDiscountAmount = controller.selectedDiscountType == 'Amount';
    final isMinOrderAmount = controller.selectedMinOrderType == 'Amount';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabeledTextField(
          label: 'Coupon Name: ',
          hintText: 'Enter coupon name',
          controller: controller.nameController,
        ),
        const SizedBox(height: 10),
        LabeledTextField(
          label: 'Coupon Type: ',
          hintText: 'Enter customar type',
          controller: controller.typeController,
        ),
        const SizedBox(height: 10),
        LabeledTextField(
          label: 'Coupon code: ',
          hintText: 'Enter coupon code',
          controller: controller.codeController,
          textCapitalization: TextCapitalization.characters,
        ),
        const SizedBox(height: 10),
        const Text('Discount Type: ', style: AppTextStyles.bodyBold),
        RadioGroup<String>(
          groupValue: controller.selectedDiscountType,
          onChanged: (val) {
            if (val != null) controller.setDiscountType(val);
          },
          child: const Row(
            children: [
              Radio<String>(value: 'Amount'),
              Text('Amount (Tk)', style: AppTextStyles.bodyBold),
              SizedBox(width: 20),
              Radio<String>(value: 'Percentage'),
              Text('Percentage (%)', style: AppTextStyles.bodyBold),
            ],
          ),
        ),
        const SizedBox(height: 10),
        LabeledTextField(
          label: isDiscountAmount
              ? 'Discount  Amount (Tk)'
              : 'Discount  Percentage (%)',
          hintText: isDiscountAmount ? 'Enter taka' : 'Enter percentage',
          controller: controller.discountValueController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 10),
        const Text('Min Order Type:', style: AppTextStyles.bodyBold),
        RadioGroup<String>(
          groupValue: controller.selectedMinOrderType,
          onChanged: (val) {
            if (val != null) controller.setMinOrderType(val);
          },
          child: const Row(
            children: [
              Radio<String>(value: 'Amount'),
              Text('Amount (Tk)'),
              SizedBox(width: 20),
              Radio<String>(value: 'Order'),
              Text('Order Count'),
            ],
          ),
        ),
        const SizedBox(height: 10),
        LabeledTextField(
          label:
              isMinOrderAmount ? 'Min Order Amount (Tk)' : 'Min Order Count',
          hintText: isMinOrderAmount ? 'Enter min taka' : 'Enter min orders',
          controller: controller.minOrderController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 15),
        LabeledTextField(
          label: 'Total Coupon Limit: ',
          hintText: 'Enter limit',
          controller: controller.totalLimitController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 10),
        LabeledTextField(
          label: 'Per User Limit: ',
          hintText: 'Enter limit',
          controller: controller.perUserLimitController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 10),
        LabeledTextField(
          label: 'Start Date: ',
          hintText: 'Enter date',
          controller: controller.startController,
          readOnly: true,
          suffixIcon: const Icon(Icons.calendar_month),
          onTap: () => controller.pickStartDate(context),
        ),
        const SizedBox(height: 10),
        LabeledTextField(
          label: 'End Date: ',
          hintText: 'Enter date',
          controller: controller.endController,
          readOnly: true,
          suffixIcon: const Icon(Icons.calendar_month),
          onTap: () => controller.pickEndDate(context),
        ),
      ],
    );
  }
}
