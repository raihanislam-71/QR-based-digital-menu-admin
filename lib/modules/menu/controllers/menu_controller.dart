import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/app_snackbar.dart';
import '../models/menu_item_model.dart';
import '../services/menu_service.dart';

class MenuItemController extends GetxController {
  static const String categoryBarId = 'menu_category_bar';
  static const String itemListId = 'menu_item_list';
  static const String uploadFormId = 'menu_upload_form';

  final MenuService _menuService = MenuService();

  String selectedCategory = 'All';
  FilePickerResult? selectedFile;
  bool isEdition = false;
  MenuItemModel? editingItem;
  List<String> existingCategories = [];
  final RxBool isSubmitting = false.obs;

  final nameController = TextEditingController();
  final categoryController = TextEditingController();
  final priceController = TextEditingController();
  final discountController = TextEditingController();
  final ratingController = TextEditingController();
  final descriptionController = TextEditingController();

  Stream<QuerySnapshot> get allMenuStream => _menuService.readAllMenuItems();
  Stream<QuerySnapshot> get filteredMenuStream =>
      _menuService.readMenuItemsByCategory(selectedCategory);

  void selectCategory(String category) {
    selectedCategory = category;
    update([categoryBarId, itemListId]);
  }

  Future<void> pickAndOpenAdd() async {
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      withData: true,
    );
    if (result == null) return;

    selectedFile = result;
    isEdition = false;
    editingItem = null;
    nameController.text = result.files.first.name;
    categoryController.clear();
    priceController.clear();
    discountController.clear();
    ratingController.clear();
    descriptionController.clear();
    await _loadCategories();
    Get.toNamed(AppRoutes.menuUpload);
  }

  Future<void> openEdit(MenuItemModel item) async {
    isEdition = true;
    editingItem = item;
    selectedFile = null;
    nameController.text = item.name;
    categoryController.text = item.category;
    priceController.text = item.price.toString();
    discountController.text = item.discount.toString();
    ratingController.text = item.rating.toString();
    descriptionController.text = item.description;
    await _loadCategories();
    Get.toNamed(AppRoutes.menuUpload);
  }

  Future<void> _loadCategories() async {
    existingCategories = await _menuService.fetchExistingCategories();
    update([uploadFormId]);
  }

  Future<void> submitMenu() async {
    final discountValue = discountController.text.trim().isEmpty
        ? '0'
        : discountController.text;
    isSubmitting.value = true;

    if (isEdition && editingItem != null) {
      await _menuService.updateMenuItem(
        docId: editingItem!.docId,
        name: nameController.text,
        category: categoryController.text,
        price: priceController.text,
        discount: discountValue,
        rating: ratingController.text,
        description: descriptionController.text,
      );
      isSubmitting.value = false;
      Get.back();
      AppSnackbar.showSuccess('Updated Successfully');
      return;
    }

    final success = await _menuService.uploadMenuItem(
      filePickerResult: selectedFile,
      customName: nameController.text,
      category: categoryController.text,
      price: priceController.text,
      discount: discountValue,
      rating: ratingController.text,
      description: descriptionController.text,
    );
    isSubmitting.value = false;

    if (success) {
      Get.back();
      AppSnackbar.showSuccess('File Uploaded Successfully.');
    } else {
      AppSnackbar.showError('Cannot upload your file.');
    }
  }

  Future<void> deleteItem(MenuItemModel item) async {
    final deleted = await _menuService.deleteMenuItem(item.docId, item.publicId);
    if (deleted) {
      AppSnackbar.showSuccess('Item Delete Successfully');
    } else {
      AppSnackbar.showError('Failed to delete from Cloudinary');
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    categoryController.dispose();
    priceController.dispose();
    discountController.dispose();
    ratingController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
