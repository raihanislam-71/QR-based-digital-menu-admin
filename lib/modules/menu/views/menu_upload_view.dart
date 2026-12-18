import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_custom_bar.dart';
import '../controllers/menu_controller.dart';

class MenuUploadView extends GetView<MenuItemController> {
  const MenuUploadView({super.key});

  Widget _buildImagePreview() {
    if (controller.isEdition && controller.editingItem != null) {
      return Image.network(controller.editingItem!.imageUrl, fit: BoxFit.cover);
    }
    final fileData = controller.selectedFile?.files.first;
    if (fileData == null) return const SizedBox();
    if (kIsWeb) {
      return Image.memory(fileData.bytes!, fit: BoxFit.cover);
    }
    return Image.file(File(fileData.path!), fit: BoxFit.cover);
  }

  Widget _buildField(String label, String hint, TextEditingController ctrl,
      {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          controller: ctrl,
          maxLines: maxLines,
          minLines: maxLines,
          keyboardType:
              maxLines > 1 ? TextInputType.multiline : TextInputType.text,
          decoration: InputDecoration(
            hintText: hint,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppCustomBar(
        title: 'Manu Upload',
        leadingIcon: Icons.fastfood_rounded,
      ),
      backgroundColor: AppColors.scaffoldBg,
      body: ResponsiveHelper.centeredBody(
        context: context,
        maxWidth: 650,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 300,
                    height: 250,
                    decoration: BoxDecoration(
                      color: AppColors.lightGreyBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: _buildImagePreview(),
                  ),
                ),
                const SizedBox(height: 10),
                const Text('Caregory',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                GetBuilder<MenuItemController>(
                  id: MenuItemController.uploadFormId,
                  builder: (ctrl) => Autocomplete<String>(
                    initialValue: TextEditingValue(
                      text: ctrl.isEdition
                          ? (ctrl.editingItem?.category ?? '')
                          : '',
                    ),
                    optionsBuilder: (textEditingValue) {
                      if (textEditingValue.text.isEmpty) {
                        return const Iterable<String>.empty();
                      }
                      return ctrl.existingCategories.where(
                        (option) => option
                            .toLowerCase()
                            .contains(textEditingValue.text.toLowerCase()),
                      );
                    },
                    onSelected: (selection) =>
                        ctrl.categoryController.text = selection,
                    fieldViewBuilder:
                        (context, textCtrl, focusNode, onFieldSubmitted) {
                      if (ctrl.isEdition && textCtrl.text.isEmpty) {
                        textCtrl.text = ctrl.categoryController.text;
                      }
                      return TextField(
                        controller: textCtrl,
                        focusNode: focusNode,
                        onChanged: (val) => ctrl.categoryController.text = val,
                        decoration: const InputDecoration(
                          hintText: 'Enter Category',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                _buildField('Name', 'Enter Food Name', controller.nameController),
                _buildField('Price', 'Enter Price', controller.priceController),
                _buildField(
                    'Discount', 'Enter Discount', controller.discountController),
                _buildField(
                    'Rating', 'Enter Rating', controller.ratingController),
                _buildField('Description', 'Enter food description...',
                    controller.descriptionController,
                    maxLines: 5),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondaryBtnBg,
                          foregroundColor: AppColors.couponCardBg,
                        ),
                        onPressed: () => Get.back(),
                        child: const Text('Cancle',
                            style: AppTextStyles.buttonBlack),
                      ),
                    ),
                    const SizedBox(width: 50),
                    Expanded(
                      child: Obx(
                        () => ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryOrange,
                            foregroundColor: AppColors.white,
                            textStyle: const TextStyle(fontSize: 18),
                          ),
                          onPressed: controller.isSubmitting.value
                              ? null
                              : controller.submitMenu,
                          child: Text(
                              controller.isEdition ? 'Update' : 'Upload'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
