

import 'package:cloud_firestore/cloud_firestore.dart';
import 'banner_cloudinary_services.dart';

class DbService {

  //Save files links to firebase
  Future<void> saveBannerData(Map<String, dynamic> data) async {
    return FirebaseFirestore.instance
        .collection("banners")
        .doc()
        .set(data);
  }

  //read all uploaded files
  Stream<QuerySnapshot> readBannerData(){
    return FirebaseFirestore.instance
        .collection("banners")
        .orderBy("created_at",descending: true)
        .snapshots();
  }

  //delete a spacific document
  Future<bool> deleteBannerData(String docId, String publicId) async {
    try{
      final result = await deleteBannerCloudinary(publicId);

      if(result){
        await FirebaseFirestore.instance
            .collection("banners")
            .doc(docId)
            .delete();
      }

      return true;

    }catch(e){
      print("Error deleting banner:$e");
    }
    return false;
  }
}
