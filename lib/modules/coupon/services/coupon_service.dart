import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:googleapis_auth/auth_io.dart' as auth;
import '../../../core/config/api_endpoints.dart';

class CouponService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> readCoupons() {
    return _firestore
        .collection(ApiEndpoints.couponsCollection)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> deleteCoupon(String docId) async {
    await _firestore
        .collection(ApiEndpoints.couponsCollection)
        .doc(docId)
        .delete();
  }

  Future<void> addCouponAndNotify({
    required Map<String, dynamic> couponData,
    required String notificationTitle,
    required String notificationBody,
  }) async {
    await _firestore.collection(ApiEndpoints.couponsCollection).add(couponData);
    await _firestore.collection(ApiEndpoints.notificationsCollection).add({
      'title': notificationTitle,
      'body': notificationBody,
      'createdAt': FieldValue.serverTimestamp(),
    });
    await _sendFCMNotification(notificationTitle, notificationBody);
  }

  Future<void> _sendFCMNotification(String title, String body) async {
    if (ApiEndpoints.fcmProjectId.isEmpty ||
        ApiEndpoints.fcmPrivateKey.isEmpty ||
        ApiEndpoints.fcmClientEmail.isEmpty) {
      debugPrint('FCM credentials not configured in .env; skipping push.');
      return;
    }

    final credentials = auth.ServiceAccountCredentials.fromJson({
      'type': 'service_account',
      'project_id': ApiEndpoints.fcmProjectId,
      'private_key': ApiEndpoints.fcmPrivateKey,
      'client_email': ApiEndpoints.fcmClientEmail,
      'client_id': ApiEndpoints.fcmClientId,
    });

    try {
      final client = await auth.clientViaServiceAccount(
        credentials,
        [ApiEndpoints.fcmMessagingScope],
      );
      final url = ApiEndpoints.fcmSendUrl(ApiEndpoints.fcmProjectId);
      final message = {
        'message': {
          'topic': 'all_users',
          'notification': {'title': title, 'body': body},
          'android': {
            'notification': {
              'click_action': 'FLUTTER_NOTIFICATION_CLICK',
              'sound': 'default',
            },
          },
        },
      };

      final response = await client.post(
        Uri.parse(url),
        headers: {'content-type': 'application/json'},
        body: jsonEncode(message),
      );

      if (response.statusCode == 200) {
        debugPrint('FCM Push Notification Sent Successfully!');
      } else {
        debugPrint('FCM Error: ${response.body}');
      }
      client.close();
    } catch (e) {
      debugPrint('Error obtaining credentials or sending FCM: $e');
    }
  }
}
