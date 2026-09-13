import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../services/banner_services/banner_cloudinary_services.dart';

class BannerUploadScreen extends StatefulWidget {
  const BannerUploadScreen({super.key});

  @override
  State<BannerUploadScreen> createState() => _BannerUploadScreenState();
}

class _BannerUploadScreenState extends State<BannerUploadScreen> {
  late TextEditingController _nameController;

  @override
  void didChangeDependencies(){
    super.didChangeDependencies();

    final selectedFile = ModalRoute.of(context)!.settings.arguments as FilePickerResult;
    _nameController = TextEditingController(text: selectedFile.files.first.name);
  }

  @override
  void dispose(){
    _nameController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

    final selectedFile = ModalRoute.of(context)!.settings.arguments as FilePickerResult;
    final fileData = selectedFile.files.first;

    return Scaffold(
      appBar: AppBar(
        title: Text("Upload Screen",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
          backgroundColor: Colors.blue.shade300,
        ),
      backgroundColor: Colors.blueGrey.shade50,

      body: Padding(
        padding: const EdgeInsets.only(top:5, left: 20,right: 20),
        child: Center(
          child: Column(
            children: [
              Container(
                width: 400,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: kIsWeb
                    ? (fileData.bytes != null
                    ? Image.memory(fileData.bytes!, fit: BoxFit.cover)
                    : const Center(child: Text("No bytes found")))
                    : (fileData.path != null
                    ? Image.file(File(fileData.path!), fit: BoxFit.cover)
                    : const Center(child: Text("No path found"))),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(label: Text("Name",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              ),
              SizedBox(height: 15),
              TextFormField(
                readOnly: true,
                initialValue: selectedFile.files.first.extension,
                decoration: InputDecoration(label: Text("Extension",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold))),
              ),
              SizedBox(height: 15),
              TextFormField(
                readOnly: true,
                initialValue:
                "${(selectedFile.files.first.size / (1024 * 1024)).toStringAsFixed(2)} MB",
                decoration: InputDecoration(label: Text("Size",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold))),
              ),
              SizedBox(height: 40),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade200,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("Cancle",style: TextStyle(fontSize: 18,color: Colors.black),),
                    ),
                  ),
                  SizedBox(width: 30),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade200,
                      ),
                      onPressed: () async {
                        final result = await uploadBannerCloudinary(
                          selectedFile,
                          _nameController.text,
                        );
                        if (result) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("File Uploadad Seccessfully."),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          Navigator.pop(context);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Cannot upload your file."),
                            duration: Duration(seconds: 2),),
                          );
                        }
                      },
                      child: Text("Upload",style: TextStyle(fontSize: 18,color: Colors.black),),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


