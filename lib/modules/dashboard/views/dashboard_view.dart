import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../controllers/dashboard_controller.dart';
import '../models/order_model.dart';
import '../widgets/order_card.dart';
import '../widgets/process_order_dialog.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard', style: AppTextStyles.appBarTitle),
        centerTitle: true,
        foregroundColor: AppColors.black,
      ),
      backgroundColor: AppColors.scaffoldBg,
      body: ResponsiveHelper.centeredBody(
        context: context,
        child: StreamBuilder<QuerySnapshot>(
          stream: controller.ordersStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(
                child: Text(
                  'No Orders found!',
                  style: TextStyle(fontSize: 16, color: AppColors.grey),
                ),
              );
            }

            controller.handleSnapshotChanges(snapshot.data!);
            final orders = snapshot.data!.docs
                .map((doc) => OrderModel.fromFirestore(doc))
                .toList();

            return ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return OrderCard(
                  order: order,
                  onAccept: () => Get.dialog(
                    ProcessOrderDialog(
                      order: order,
                      onConfirm: (unavailableNames, waitTime) =>
                          controller.confirmOrder(
                        order: order,
                        unavailableItemNames: unavailableNames,
                        waitTimeText: waitTime,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
