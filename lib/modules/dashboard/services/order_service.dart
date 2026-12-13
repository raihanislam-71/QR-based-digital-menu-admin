import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/config/api_endpoints.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> readRecentOrders() {
    final twentyFourHoursAgo = DateTime.now().subtract(
      const Duration(hours: 24),
    );
    return _firestore
        .collection(ApiEndpoints.ordersCollection)
        .where('createdAt', isGreaterThan: twentyFourHoursAgo)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> updateOrderStatus({
    required String docId,
    required String status,
    required String estimatedTime,
    required String unavailableMessage,
    required List updatedItems,
  }) async {
    await _firestore.collection(ApiEndpoints.ordersCollection).doc(docId).update({
      'status': status,
      'estimatedTime': estimatedTime,
      'unavailableMessage': unavailableMessage,
      'item': updatedItems,
    });
  }
}
