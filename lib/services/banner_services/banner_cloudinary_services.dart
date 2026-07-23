import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:digital_manu_admin_panal/services/banner_services/dbService.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';


//uploading files to cloudinary
Future<bool> uploadBannerCloudinary(FilePickerResult? filePickerResult, String customName) async {
  if (filePickerResult == null || filePickerResult.files.isEmpty) {
    return false;
  }

  String cloudName = dotenv.env['CLOUDINARY_CLOUD_NAME'] ?? '';

  var uri = Uri.parse("http://api.cloudinary.com/v1_1/$cloudName/image/upload");
  var request = http.MultipartRequest("POST", uri);

  if (kIsWeb) {
    request.files.add(
      http.MultipartFile.fromBytes(
        'file',
        filePickerResult.files.first.bytes!,
        filename: filePickerResult.files.first.name,
      ),
    );
  } else {
    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        filePickerResult.files.first.path!,
        filename: filePickerResult.files.first.name,
      ),
    );
  }

  request.fields["upload_preset"] ='banner-preset';
  request.fields["resource_type"] ='image';

  var response = await request.send();

  var responseBody = await response.stream.bytesToString();

  print(responseBody);

  if(response.statusCode == 200){
    var jsonResponse = jsonDecode(responseBody);
    Map<String,dynamic> requiredData = {
      "name" : customName,
      "public_id" : jsonResponse["public_id"],
      "extension" : filePickerResult.files.first.extension,
      "size" : jsonResponse["bytes"].toString(),
      "url" : jsonResponse["secure_url"],
      "created_at" : FieldValue.serverTimestamp(),
    };

    await DbService().saveBannerData(requiredData);
    print("Upload Successful!");
    return true;
  }else{
    print("Upload failed with status : ${response.statusCode}");
    return false;
  }
}

//delete  specific file from cloudinary
Future<bool> deleteBannerCloudinary(String publicId) async{
  String cloudName = dotenv.env['CLOUDINARY_CLOUD_NAME'] ?? '';
  String apiKey = dotenv.env['CLOUDINARY_API_KEY'] ?? '';
  String apiSecret = dotenv.env['CLOUDINARY_API_SECRET'] ?? '';

  int timestamp = DateTime.now().millisecondsSinceEpoch ~/1000;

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
      print("File delete successfully.");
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

