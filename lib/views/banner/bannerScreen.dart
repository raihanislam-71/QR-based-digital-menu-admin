/*
import 'dart:io';
import 'package:digital_manu_admin_panal/services/banner_services/dbService.dart';
import 'package:digital_manu_admin_panal/views/banner/preview_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../services/banner_services/banner_cloudinary_services.dart';
import 'banner_upload_screen.dart';

class BannerScreen extends StatefulWidget {
  const BannerScreen({super.key});

  @override
  State<BannerScreen> createState() => _BannerScreenState();
}

class _BannerScreenState extends State<BannerScreen> {
  FilePickerResult? _filePickerResult;
  void _openFilePicker() async {
    FilePickerResult? result = await FilePicker.pickFiles(type: FileType.image,withData: true);

    setState(() {
      _filePickerResult = result;
    });

    if (_filePickerResult != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BannerUploadScreen(),
          settings: RouteSettings(arguments: _filePickerResult),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Banner Screen",style: TextStyle(fontSize: 25,),),
          backgroundColor: Colors.blue.shade300,
      ),
      backgroundColor: Colors.blueGrey.shade50,

      body: Stack(
        children: [
          StreamBuilder(
          stream: DbService().readBannerData(),
            builder: (context , snapshot) {
              if(snapshot.hasData){
                List uploadFiles = snapshot.data!.docs;
                if(uploadFiles.isEmpty){
                  return Center(child: Text("No Upload Banner"),);
                }else{
                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: uploadFiles.length,
                    itemBuilder: (context , index) {
                      String name = uploadFiles[index]["name"];
                      String ext = uploadFiles[index]["extension"];
                      String public_id = uploadFiles[index]["public_id"];
                      String fileUrl = uploadFiles[index]["url"];
                      return GestureDetector(
                        onLongPress: (){
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(

                              title: const Text("delete file"),
                              content: const Text("Are you sure you want to delete?"),

                              actions: [

                                TextButton(onPressed: (){
                                  Navigator.pop(context);
                                }, child: Text("No"),),

                                TextButton(onPressed: () async {
                                  final bool deleteResult = await DbService()
                                      .deleteBannerData(snapshot.data!.docs[index].id, public_id);

                                  if(deleteResult){
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("File deleted"),
                                      ),
                                    );
                                  }else{
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Error in deleting file."),
                                      ),
                                    );
                                  }
                                  Navigator.pop(context);
                                }, child: Text("Yes")),
                              ],
                            ),
                          );
                        },
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => PreviewImage(url: fileUrl),),);
                        },
                        child: Container(
                          color: Colors.grey.shade50,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                  child: Image.network(
                                    fileUrl,
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                  )
                              ),
                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              }else if(snapshot.hasError){
                return Center(child: Text(snapshot.error.toString()),);
              }else{
                return Center(child: CircularProgressIndicator(),);
              }
            },
          ),
          Positioned(
              bottom: 80,
              right: 20,
              child: FloatingActionButton(
                backgroundColor: Colors.blue.shade200,
                  onPressed: (){
                    _openFilePicker();
                  },
                  child: Icon(Icons.add),

              ),
          ),
        ],
      )
    );
  }
}
*/



import 'package:cached_network_image/cached_network_image.dart';
import 'package:digital_manu_admin_panal/services/banner_services/dbService.dart';
import 'package:digital_manu_admin_panal/views/banner/preview_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'banner_upload_screen.dart';
class BannerScreen extends StatefulWidget {
  const BannerScreen({super.key});

  @override
  State<BannerScreen> createState() => _BannerScreenState();
}

class _BannerScreenState extends State<BannerScreen> {
  FilePickerResult? _filePickerResult;
  void _openFilePicker() async {
    FilePickerResult? result = await FilePicker.pickFiles(type: FileType.image, withData: true);

    setState(() {
      _filePickerResult = result;
    });

    if (_filePickerResult != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BannerUploadScreen(),
          settings: RouteSettings(arguments: _filePickerResult),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Banner Screen",
          style: TextStyle(fontSize:24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        foregroundColor: Colors.black,
        backgroundColor: Colors.orangeAccent.shade400
      ),
      backgroundColor: Colors.blueGrey.shade50,

      body: Stack(
        children: [
          StreamBuilder(
            stream: DbService().readBannerData(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                List uploadFiles = snapshot.data!.docs;
                if (uploadFiles.isEmpty) {
                  return Center(child: Text("No Upload Banner"));
                } else {
                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    padding: EdgeInsets.all(8),
                    itemCount: uploadFiles.length,
                    itemBuilder: (context, index) {
                      String name = uploadFiles[index]["name"];
                      // String ext = uploadFiles[index]["extension"];
                      String public_id = uploadFiles[index]["public_id"];
                      String fileUrl = uploadFiles[index]["url"];
                      return GestureDetector(
                        onLongPress: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("delete file"),
                              content: const Text("Are you sure you want to delete?"),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  child: Text("No"),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    final bool deleteResult = await DbService()
                                        .deleteBannerData(snapshot.data!.docs[index].id, public_id);

                                    if (deleteResult) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text("File deleted"),duration: Duration(seconds: 2),),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text("Error in deleting file."),duration: Duration(seconds: 2),),
                                      );
                                    }
                                    Navigator.pop(context);
                                  },
                                  child: Text("Yes"),
                                ),
                              ],
                            ),
                          );
                        },
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => PreviewImage(url: fileUrl)),
                          );
                        },
                        child: Container(
                          color: Colors.grey.shade50,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [

                              Expanded(
                                child: CachedNetworkImage(
                                  imageUrl: fileUrl,
                                  width: double.infinity,
                                  height: double.infinity,
                                  fit: BoxFit.cover,
                                  fadeInDuration: Duration.zero,
                                  fadeOutDuration: Duration.zero,
                                  placeholder: (context, url) => Container(
                                    color: Colors.grey.shade200,
                                  ),
                                  errorWidget: (context, url, error) => Container(
                                    color: Colors.grey.shade200,
                                    child: const Icon(Icons.broken_image, color: Colors.grey),
                                  ),
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              } else if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              } else {
                return Center(child: CircularProgressIndicator());
              }
            },
          ),
          Positioned(
            bottom: 80,
            right: 20,
            child: FloatingActionButton(
              foregroundColor: Colors.white,
              backgroundColor: Colors.orangeAccent.shade200,
              onPressed: () {
                _openFilePicker();
              },
              child: Icon(Icons.add),
            ),
          ),
        ],
      ),
    );
  }
}
