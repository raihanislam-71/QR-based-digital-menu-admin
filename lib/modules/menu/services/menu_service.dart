import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import '../../../core/config/api_endpoints.dart';
import '../../../core/services/cloudinary_service.dart';

class MenuService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> readAllMenuItems() {
    return _firestore
        .collection(ApiEndpoints.menuItemsCollection)
        .snapshots();
  }

  Stream<QuerySnapshot> readMenuItemsByCategory(String category) {
    final collection = _firestore.collection(ApiEndpoints.menuItemsCollection);
    if (category == 'All') {
      return collection.orderBy('created_at', descending: true).snapshots();
    }
    return collection.where('category', isEqualTo: category).snapshots();
  }

  Future<List<String>> fetchExistingCategories() async {
    try {
      final snapshot = await _firestore
          .collection(ApiEndpoints.menuItemsCollection)
          .get();
      final categorySet = <String>{};
      for (final doc in snapshot.docs) {
        final data = doc.data();
        final cat = data['category']?.toString() ?? '';
        if (cat.isNotEmpty) {
          categorySet.add(cat);
        }
      }
      return categorySet.toList();
    } catch (e) {
      debugPrint('Error fetching categories: $e');
      return [];
    }
  }

  Future<bool> uploadMenuItem({
    required FilePickerResult? filePickerResult,
    required String customName,
    required String category,
    required String price,
    required String discount,
    required String rating,
    required String description,
  }) async {
    final jsonResponse = await CloudinaryService.uploadImage(
      filePickerResult: filePickerResult,
      uploadPreset: ApiEndpoints.menuUploadPreset,
    );
    if (jsonResponse == null) return false;

    await _firestore.collection(ApiEndpoints.menuItemsCollection).add({
      'imageUrl': jsonResponse['secure_url'],
      'name': customName,
      'category': category.isEmpty ? 'All' : category,
      'price': double.tryParse(price) ?? 0.0,
      'discount': discount.isEmpty ? '0' : discount,
      'rating': double.tryParse(rating) ?? 0.0,
      'description': description.isEmpty ? 'No description' : description,
      'public_id': jsonResponse['public_id'],
      'created_at': FieldValue.serverTimestamp(),
    });
    return true;
  }

  Future<void> updateMenuItem({
    required String docId,
    required String name,
    required String category,
    required String price,
    required String discount,
    required String rating,
    required String description,
  }) async {
    await _firestore
        .collection(ApiEndpoints.menuItemsCollection)
        .doc(docId)
        .update({
      'name': name,
      'category': category,
      'price': price,
      'discount': discount,
      'rating': rating,
      'description': description,
    });
  }

  Future<bool> deleteMenuItem(String docId, String publicId) async {
    try {
      final cloudDeleted = await CloudinaryService.deleteImage(publicId);
      if (!cloudDeleted) return false;

      await _firestore
          .collection(ApiEndpoints.menuItemsCollection)
          .doc(docId)
          .delete();
      return true;
    } catch (e) {
      debugPrint('Error deleting menu item: $e');
      return false;
    }
  }
}
