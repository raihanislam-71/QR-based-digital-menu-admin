import 'package:cloud_firestore/cloud_firestore.dart';

class BannerModel {
  final String docId;
  final String name;
  final String publicId;
  final String url;

  BannerModel({
    required this.docId,
    required this.name,
    required this.publicId,
    required this.url,
  });

  factory BannerModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return BannerModel(
      docId: doc.id,
      name: data['name'] ?? '',
      publicId: data['public_id'] ?? '',
      url: data['url'] ?? '',
    );
  }
}
