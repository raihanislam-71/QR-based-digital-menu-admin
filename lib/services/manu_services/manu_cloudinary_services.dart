import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';


//uploading files to cloudinary
Future<bool> uploadManuCloudinary({
  required FilePickerResult? filePickerResult,
  required String customName,
  required String category,
  required String price,
  required String discount,
  required String rating,
  required String description,
}) async {
  if(filePickerResult == null || filePickerResult.files.isEmpty){
    return false;
  }

  String cloudName = dotenv.env['CLOUDINARY_CLOUD_NAME'] ?? '';

  var uri = Uri.parse("http://api.cloudinary.com/v1_1/$cloudName/image/upload");
  var request = http.MultipartRequest("POST" , uri);

  if(kIsWeb){
    request.files.add(
      http.MultipartFile.fromBytes(
        'file',
        filePickerResult.files.first.bytes!,
        filename: filePickerResult.files.first.name,
      ),
    );
  }else{
    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        filePickerResult.files.first.path!,
        filename: filePickerResult.files.first.name,
      ),
    );
  }

  request.fields["upload_preset"] = 'manu-item-preset';
  request.fields['resource_type'] = 'image';

  var response = await request.send();
  var responseBody = await response.stream.bytesToString();
  print(responseBody);

  if(response.statusCode == 200){
    var jsonResponse = jsonDecode(responseBody);
    await FirebaseFirestore.instance.collection('manu_item').add({
      "imageUrl" : jsonResponse['secure_url'],
      "name" : customName,
      "category" : category.isEmpty ? "All" : category,
      "price" : double.tryParse(price) ?? 0.0,
      "discount" : discount.isEmpty ? "0" : discount,
      "rating" : double.tryParse(rating) ?? 0.0,
      "description" : description.isEmpty ? "No description" : description,
      "public_id" : jsonResponse["public_id"],
      'created_at' : FieldValue.serverTimestamp(),
    });
    print("Upload Successful!");
    return true;
  }else{
    print("Upload failed with status : ${response.statusCode}");
    return false;
  }

}


//delete  specific file from cloudinary
Future<bool> deleteManuItemCloudinary(String publicId) async{
  String cloudName = dotenv.env['CLOUDINARY_CLOUD_NAME'] ?? '';
  String apiKey = dotenv.env['CLOUDINARY_API_KEY'] ?? '';
  String apiSecret = dotenv.env['CLOUDINARY_API_SECRET'] ?? '';

  int timestamp = DateTime.now().millisecondsSinceEpoch ~/ 1000;

  String toSign = 'public_id=$publicId&timestamp=$timestamp$apiSecret';

  var bytes = utf8.encode(toSign);
  var digest = sha1.convert(bytes);
  var signature = digest.toString();

  var uri = Uri.parse("https://api.cloudinary.com/v1_1/$cloudName/image/destroy");

  var response = await http.post(
    uri,
    body: {
      'public_id' : publicId,
      'timestamp' : timestamp.toString(),
      'api_key' : apiKey,
      'signature' : signature,
    },
  );

  if(response.statusCode == 200){
    var responseBody = jsonDecode(response.body);
    print(responseBody);
    if(responseBody['result'] == 'ok'){
      print("File delete Successfully.");
      return true;
    }else{
      print("Failed to delete the file.");
      return false;
    }
  }else{
    print("Failed to delete the file, Status: ${response.statusCode} : ${response.reasonPhrase}");
    return false;
  }

}