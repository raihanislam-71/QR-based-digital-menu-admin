import 'package:cloud_firestore/cloud_firestore.dart';

class OrderItemModel {
  final String name;
  final int quantity;
  final double price;
  final Map<String, dynamic> raw;

  OrderItemModel({
    required this.name,
    required this.quantity,
    required this.price,
    required this.raw,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      name: map['name'] ?? 'Unknown Item',
      quantity: (map['quantity'] ?? 0) is int
          ? map['quantity'] as int
          : int.tryParse(map['quantity'].toString()) ?? 0,
      price: (map['price'] ?? 0).toDouble(),
      raw: map,
    );
  }
}

class OrderModel {
  final String docId;
  final String tableNumber;
  final String status;
  final dynamic totalPrice;
  final List<OrderItemModel> items;

  OrderModel({
    required this.docId,
    required this.tableNumber,
    required this.status,
    required this.totalPrice,
    required this.items,
  });

  bool get isPending => status == 'panding';

  factory OrderModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final rawItems = data['item'] != null ? List.from(data['item']) : <dynamic>[];
    final parsedItems = rawItems
        .map((e) => OrderItemModel.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();

    return OrderModel(
      docId: doc.id,
      tableNumber: (data['tableNumber'] ?? 'N/A').toString(),
      status: data['status'] ?? 'panding',
      totalPrice: data['totalPrice'] ?? 0,
      items: parsedItems,
    );
  }
}
