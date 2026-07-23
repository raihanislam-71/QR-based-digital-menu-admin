

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_manu_admin_panal/services/manu_services/manu_cloudinary_services.dart';

class ManuDbservice {

  //Save files links to firebase
  Future<void> saveManuItemData(Map<String, dynamic> data) async{
    return FirebaseFirestore.instance
        .collection("manu_item")
        .doc()
        .set(data);
  }

  //read all uploaded files
  Stream<QuerySnapshot> readManuItemData(){
    return FirebaseFirestore.instance
        .collection("manu_item")
        .orderBy("created_at",descending: true)
        .snapshots();
  }

  //delete a spacific document
  Future<bool> deleteManuItemData(String docId , String publicId) async{
    try{
      final result = await deleteManuItemCloudinary(publicId);
      if(result){
        await FirebaseFirestore.instance
            .collection("manu_item")
            .doc(docId)
            .delete();
      }
      return true;
    }catch(e){
      print("Error deleting manu item: $e");
      return false;
    }
  }
}