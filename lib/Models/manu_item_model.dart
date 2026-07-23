import 'package:cloud_firestore/cloud_firestore.dart';

class ManuItemModel {
  final String docId;
  final String name;
  final String description;
  final double price;
  final double discount;
  final double rating;
  final String category;
  final String imageUrl;
  final String publicId;
  final Timestamp? createdAt;

  ManuItemModel({
    required this.docId,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
    required this.rating,
    required this.category,
    required this.imageUrl,
    required this.publicId,
    this.createdAt,
  });

  // Calculated field - discount thakle final price
  double get finalPrice => price - (price * (discount / 100));

  bool get hasDiscount => discount > 0;

  // Firestore document theke model banano
  factory ManuItemModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return ManuItemModel(
      docId: doc.id,
      name: data['name'] ?? 'Unknown',
      description: data['description'] ?? '',
      price: double.tryParse(data['price']?.toString() ?? '0') ?? 0.0,
      discount: double.tryParse(data['discount']?.toString() ?? '0') ?? 0.0,
      rating: double.tryParse(data['rating']?.toString() ?? '0') ?? 0.0,
      category: data['category'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      publicId: data['public_id'] ?? '',
      createdAt: data['created_at'] as Timestamp?,
    );
  }

  // Model theke Map banano (Firestore e save korar jonno)
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "description": description,
      "price": price,
      "discount": discount,
      "rating": rating,
      "category": category,
      "imageUrl": imageUrl,
      "public_id": publicId,
      "created_at": createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}