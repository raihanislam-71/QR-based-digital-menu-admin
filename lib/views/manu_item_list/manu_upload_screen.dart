import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_manu_admin_panal/services/manu_services/manu_cloudinary_services.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class manuUploadScreen extends StatefulWidget {
  final bool isEdition;
  final String? docId;
  final Map<String, dynamic>? existingData;

  const manuUploadScreen({
    super.key,
    this.isEdition = false,
    this.docId,
    this.existingData,
  });

  @override
  State<manuUploadScreen> createState() => _manuUploadScreenState();
}

class _manuUploadScreenState extends State<manuUploadScreen> {
  late TextEditingController _nameController;
  late TextEditingController _categoryController;
  late TextEditingController _priceController;

  late TextEditingController _discountController;
  late TextEditingController _ratingController;

  late TextEditingController _descriptionController;

  List<String> _esistingCategories = [];

  void initState() {
    super.initState();
    _fetchExistingCategories();
    _categoryController = TextEditingController(
      text: widget.isEdition ? widget.existingData!['category'] : "",
    );
    _priceController = TextEditingController(
      text: widget.isEdition ? widget.existingData!['price'].toString() : "",
    );
    _discountController = TextEditingController(
      text: widget.isEdition ? widget.existingData!['discount'].toString() : "",
    );
    _ratingController = TextEditingController(
      text: widget.isEdition ? widget.existingData!['rating'].toString() : "",
    );
    _descriptionController = TextEditingController(
      text: widget.isEdition ? widget.existingData!['description'] : "",
    );
  }

  void didChangeDependencies() {
    super.didChangeDependencies();

    if (widget.isEdition) {
      _nameController = TextEditingController(
        text: widget.existingData!['name'],
      );
    } else {
      final selectedFile =
          ModalRoute.of(context)!.settings.arguments as FilePickerResult?;
      _nameController = TextEditingController(
        text: selectedFile?.files.first.name ?? "",
      );
    }
  }

  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _priceController.dispose();
    _discountController.dispose();
    _ratingController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _fetchExistingCategories() async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('manu_item')
          .get();
      Set<String> categorySet = {};

      for (var doc in snapshot.docs) {
        String? cat = doc['category'];
        if (cat != null && cat.isNotEmpty) {
          categorySet.add(cat);
        }
      }
      setState(() {
        _esistingCategories = categorySet.toList();
      });
    } catch (e) {
      print("Error fetching categories: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final FilePickerResult? selectedFile = widget.isEdition
        ? null
        : ModalRoute.of(context)!.settings.arguments as FilePickerResult?;
    final fileData = selectedFile?.files.first;

    return Scaffold(
      appBar: AppBar(
        title: Text("Manu Upload",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.blue.shade200,
      ),
      backgroundColor: Colors.grey.shade50,

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //Image
              Center(
                child: Container(
                  width: 300,
                  height: 250,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: widget.isEdition
                      ? Image.network(
                          widget.existingData!['imageUrl'],
                          fit: BoxFit.cover,
                        )
                      : (kIsWeb
                            ? Image.memory(fileData!.bytes!, fit: BoxFit.cover)
                            : Image.file(
                                File(fileData!.path!),
                                fit: BoxFit.cover,
                              )),
                ),
              ),
              SizedBox(height: 10),
              Text("Caregory", style: TextStyle(fontWeight: FontWeight.bold)),
              Autocomplete<String>(
                initialValue: TextEditingValue(text: widget.isEdition ? widget.existingData!['category'] : ""),
                
                optionsBuilder: (TextEditingValue textEditingValue) {
                  if (textEditingValue.text.isEmpty) {
                    return const Iterable<String>.empty();
                  }
                  return _esistingCategories.where((String option) {
                    return option.toLowerCase().contains(
                      textEditingValue.text.toLowerCase(),
                    );
                  });
                },
                onSelected: (String selection) {
                  _categoryController.text = selection;
                },
                fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                      if (widget.isEdition && controller.text.isEmpty) {
                        controller.text = _categoryController.text;
                      }

                      return TextField(
                        controller: controller,
                        focusNode: focusNode,
                        onChanged: (value) {
                          _categoryController.text = value;
                        },
                        decoration: InputDecoration(
                          hintText: "Enter Category",
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(horizontal: 10),
                        ),
                      );
                    },
              ),
              SizedBox(height: 10),
              Text("Name",style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: "Enter Food Name",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              Text("Price",style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                controller: _priceController,
                decoration: InputDecoration(
                  hintText: "Enter Price",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              Text("Discount",style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                controller: _discountController,
                decoration: InputDecoration(
                  hintText: "Enter Discount",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              Text("Rating",style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                controller: _ratingController,
                decoration: InputDecoration(
                  hintText: "Enter Rating",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              Text("Description",style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                maxLines: 5,
                minLines: 5,
                controller: _descriptionController,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  hintText: "Enter food description...",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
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
                  SizedBox(width: 50),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade200,
                        foregroundColor: Colors.black,
                        textStyle: TextStyle(fontSize: 18),
                      ),
                      onPressed: () async {
                        String discountValue = _discountController.text.trim().isEmpty
                            ? "0"
                            : _discountController.text;

                        //Update
                        if (widget.isEdition) {
                        // final updateResult = await FirebaseFirestore.instance
                        await FirebaseFirestore.instance
                              .collection('manu_item')
                              .doc(widget.docId)
                              .update({
                                'name': _nameController.text,
                                'category': _categoryController.text,
                                'price': _priceController.text,
                                'discount': discountValue,
                                'rating': _ratingController.text,
                                'description': _descriptionController.text,
                              });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Updated Successfully"),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          Navigator.pop(context);
                        } else {
                          // New add
                          final uploadResult = await uploadManuCloudinary(
                            filePickerResult: selectedFile,
                            customName: _nameController.text,
                            category: _categoryController.text,
                            price: _priceController.text,
                            discount:discountValue,
                            rating: _ratingController.text,
                            description: _descriptionController.text,
                          );
                          if (uploadResult) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("File Uploaded Successfully."),
                                duration: Duration(seconds: 2),
                              ),
                            );
                            Navigator.pop(context);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Cannot upload your file."),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          }
                        }
                      },
                      child: Text(widget.isEdition ? "Update" : "Upload"),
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
