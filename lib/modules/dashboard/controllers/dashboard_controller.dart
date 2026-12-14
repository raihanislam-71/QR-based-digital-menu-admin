import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get.dart';
import '../../../core/config/api_endpoints.dart';
import '../models/order_model.dart';
import '../services/order_service.dart';

class DashboardController extends GetxController {
  final OrderService _orderService = OrderService();
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool _isFirstLoad = true;

  Stream<QuerySnapshot> get ordersStream => _orderService.readRecentOrders();

  void handleSnapshotChanges(QuerySnapshot snapshot) {
    if (snapshot.docs.isEmpty) {
      _isFirstLoad = false;
      return;
    }

    final hasNewOrder = snapshot.docChanges.any(
      (change) => change.type == DocumentChangeType.added,
    );
    if (hasNewOrder) {
      if (!_isFirstLoad) {
        _playNotificationSound();
      } else {
        _isFirstLoad = false;
      }
    }
  }

  Future<void> _playNotificationSound() async {
    try {
      if (kIsWeb) {
        await _audioPlayer.play(UrlSource(ApiEndpoints.webNotificationSoundUrl));
      } else {
        FlutterRingtonePlayer().playNotification();
      }
    } catch (e) {
      debugPrint('Sound play error: $e');
    }
  }

  Future<void> confirmOrder({
    required OrderModel order,
    required List<String> unavailableItemNames,
    required String waitTimeText,
  }) async {
    final finalItems = order.items
        .where((item) => !unavailableItemNames.contains(item.name))
        .map((item) => item.raw)
        .toList();

    final unavailableMsg = unavailableItemNames.isNotEmpty
        ? 'Sorry, ${unavailableItemNames.join(', ')} not available.'
        : '';

    final time = waitTimeText.isNotEmpty ? '$waitTimeText mins.' : '';

    await _orderService.updateOrderStatus(
      docId: order.docId,
      status: 'accepted',
      estimatedTime: time,
      unavailableMessage: unavailableMsg,
      updatedItems: finalItems,
    );
  }

  @override
  void onClose() {
    _audioPlayer.dispose();
    super.onClose();
  }
}
