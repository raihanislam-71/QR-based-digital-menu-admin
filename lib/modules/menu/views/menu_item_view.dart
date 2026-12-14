import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../controllers/menu_controller.dart';
import '../models/menu_item_model.dart';
import '../widgets/menu_category_bar.dart';
import '../widgets/menu_item_card.dart';
import '../widgets/menu_manage_dialog.dart';

class MenuItemView extends GetView<MenuItemController> {
  const MenuItemView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Screen', style: AppTextStyles.appBarTitleWhite),
        foregroundColor: AppColors.black,
        backgroundColor: AppColors.orangeAppBar,
      ),
      backgroundColor: AppColors.scaffoldBg,
      body: ResponsiveHelper.centeredBody(
        context: context,
        child: Column(
          children: [
            StreamBuilder<QuerySnapshot>(
              stream: controller.allMenuStream,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const SizedBox();

                final categorySet = <String>{'All'};
                for (final doc in snapshot.data!.docs) {
                  final data = doc.data() as Map<String, dynamic>;
                  final cat = data['category']?.toString() ?? '';
                  if (cat.isNotEmpty) categorySet.add(cat);
                }
                final categories = categorySet.toList();

                return GetBuilder<MenuItemController>(
                  id: MenuItemController.categoryBarId,
                  builder: (ctrl) => MenuCategoryBar(
                    categories: categories,
                    selectedCategory: ctrl.selectedCategory,
                    onSelect: ctrl.selectCategory,
                  ),
                );
              },
            ),
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: GetBuilder<MenuItemController>(
                      id: MenuItemController.itemListId,
                      builder: (ctrl) => StreamBuilder<QuerySnapshot>(
                        stream: ctrl.filteredMenuStream,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }
                          if (!snapshot.hasData ||
                              snapshot.data!.docs.isEmpty) {
                            return const Center(child: Text('No item found'));
                          }

                          final items = snapshot.data!.docs
                              .map((doc) => MenuItemModel.fromFirestore(doc))
                              .toList();

                          return ListView.builder(
                            padding: const EdgeInsets.fromLTRB(12, 12, 12, 150),
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return MenuItemCard(
                                item: item,
                                onLongPress: () => Get.dialog(
                                  MenuManageDialog(
                                    item: item,
                                    onEdit: () => ctrl.openEdit(item),
                                    onDelete: () => ctrl.deleteItem(item),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 80,
                    right: 20,
                    child: FloatingActionButton(
                      foregroundColor: AppColors.white,
                      backgroundColor: AppColors.orangeFab,
                      onPressed: controller.pickAndOpenAdd,
                      child: const Icon(Icons.add),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
