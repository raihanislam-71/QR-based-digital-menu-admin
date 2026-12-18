import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../models/order_model.dart';

class ProcessOrderDialog extends StatefulWidget {
  final OrderModel order;
  final void Function(List<String> unavailableNames, String waitTime) onConfirm;

  const ProcessOrderDialog({
    super.key,
    required this.order,
    required this.onConfirm,
  });

  @override
  State<ProcessOrderDialog> createState() => _ProcessOrderDialogState();
}

class _ProcessOrderDialogState extends State<ProcessOrderDialog> {
  final List<String> _unavailableItems = [];
  final TextEditingController _timeController = TextEditingController();

  @override
  void dispose() {
    _timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Process Order'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Uncheck items that are NOT available : '),
            const Divider(thickness: 1, color: AppColors.black),
            ...widget.order.items.map(
              (item) => CheckboxListTile(
                title: Text(item.name),
                value: !_unavailableItems.contains(item.name),
                onChanged: (val) {
                  setState(() {
                    if (val == false) {
                      _unavailableItems.add(item.name);
                    } else {
                      _unavailableItems.remove(item.name);
                    }
                  });
                },
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _timeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Wait Time (Mins)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondaryBtnBg,
                  foregroundColor: AppColors.couponCardBg,
                ),
                onPressed: () => Get.back(),
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: AppColors.couponCardBg),
                ),
              ),
            ),
            const SizedBox(width: 30),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOrange,
                ),
                onPressed: () {
                  widget.onConfirm(
                    List<String>.from(_unavailableItems),
                    _timeController.text,
                  );
                  Get.back();
                },
                child: const Text(
                  'Confirm Order',
                  style: TextStyle(color: AppColors.white),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
