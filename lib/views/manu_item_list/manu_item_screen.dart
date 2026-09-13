
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_manu_admin_panal/services/manu_services/manu_cloudinary_services.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'manu_upload_screen.dart';

class ManuItemScreen extends StatefulWidget {
  const ManuItemScreen({super.key});

  @override
  State<ManuItemScreen> createState() => _ManuItemScreenState();
}

class _ManuItemScreenState extends State<ManuItemScreen> {
  FilePickerResult? _filePickerResult;
  String selectedCategory = "All";

  void _openFilePicker() async {
    FilePickerResult? result = await FilePicker.pickFiles(
      type: FileType.image,
      withData: true,
    );

    setState(() {
      _filePickerResult = result;
    });

    if (_filePickerResult != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => manuUploadScreen(),
          settings: RouteSettings(arguments: _filePickerResult),
        ),
      );
    }
  }

  //Edit / Delete
  void _showEditDeleteDialog(
    BuildContext context,
    String docId,
    Map<String, dynamic> data,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Manage Item",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 10),
                Text(
                  "What do you want to do with '${data['name']}'?",
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),

                //edit / delete button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade400,
                      ),
                      onPressed: () {
                        Navigator.pop(context);

                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => manuUploadScreen(
                                  isEdition: true,
                                  docId: docId,
                                  existingData: data,
                                )
                            ),
                        );
                      },
                      icon: const Icon(Icons.edit, color: Colors.white),
                      label: const Text(
                        "Edit",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade400,
                      ),
                      onPressed: () {
                        _deleteItem(docId, data['public_id']);
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.delete, color: Colors.white),
                      label: const Text(
                        "delete",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  //delete function
  void _deleteItem(String docId, String publicId) async {
    bool cloudDeleted = await deleteManuItemCloudinary(publicId);

    if (cloudDeleted) {
      await FirebaseFirestore.instance
          .collection('manu_item')
          .doc(docId)
          .delete();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Item Delete Successfully"),duration: Duration(seconds: 2),));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to delete from Cloudinary"),duration: Duration(seconds: 2),),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Menu Screen",
          style: TextStyle(fontSize:24, fontWeight: FontWeight.bold , color: Colors.white),
        ),
        foregroundColor: Colors.black,
        backgroundColor: Colors.orangeAccent.shade400
      ),
      backgroundColor: Colors.blueGrey.shade50,

      body: Column(
        children: [
          //Category section
          StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection('manu_item')
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox();

              Set<String> categorySet = {"All"};
              for (var doc in snapshot.data!.docs) {
                // var data = doc.data() as Map<String, dynamic>;
                var data = doc.data() as Map<dynamic, dynamic>;
                if (data['category'] != null &&
                    data['category'].toString().isNotEmpty) {
                  categorySet.add(data['category']);
                }
              }
              List<String> categories = categorySet.toList();

              return Container(
                height: 60,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedCategory == categories[index];
                    return GestureDetector(
                      onTap: () => setState(() {
                        selectedCategory = categories[index];
                      }),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.orange : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 4),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),

          //Item list
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: selectedCategory == 'All'
                        ? FirebaseFirestore.instance
                              .collection('manu_item')
                              .orderBy('created_at', descending: true)
                              .snapshots()
                        : FirebaseFirestore.instance
                              .collection('manu_item')
                              .where('category', isEqualTo: selectedCategory)
                              .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return const Center(child: Text("No item found"));
                      }
                      final items = snapshot.data!.docs;

                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(12, 12, 12, 150),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          var data =
                              items[index].data() as Map<String, dynamic>;
                          String docId = items[index].id;

                          double mainPrice = double.tryParse(data['price'].toString()) ?? 0.0;
                          double discountPercent = double.tryParse(data['discount']?.toString() ?? '0') ?? 0.0;
                          double finalPrice = mainPrice - (mainPrice * (discountPercent / 100));
                          bool hasDiscount = discountPercent > 0;

                          return GestureDetector(
                            onLongPress: () =>
                                _showEditDeleteDialog(context, docId, data),
                            child: Card(
                              elevation: 3,
                              margin: const EdgeInsets.only(bottom: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),

                              child: Stack(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Row(
                                      children: [
                                        
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: CachedNetworkImage(
                                            imageUrl: data['imageUrl'] ?? '',
                                            width: 90,
                                            height: 90,
                                            fit: BoxFit.cover,
                                            fadeInDuration: Duration.zero,
                                            fadeOutDuration: Duration.zero,
                                            placeholder: (context, url) => Container(
                                              width: 90,
                                              height: 90,
                                              color: Colors.grey.shade200,
                                            ),
                                            errorWidget: (context, url, error) => const Icon(
                                              Icons.fastfood,
                                              size: 50,
                                            ),
                                          ),
                                        ),

                                        const SizedBox(width: 15),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                data['name'] ?? "UnKnown",
                                                style: TextStyle(
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                data['description'] ?? '',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: 13,
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      if(hasDiscount)
                                                        Text(
                                                          "Tk $mainPrice",
                                                          style: const TextStyle(
                                                            fontSize: 12,
                                                            color: Colors.red,
                                                            decoration: TextDecoration.lineThrough,
                                                          ),
                                                        ),
                                                      Text(
                                                        "Tk ${hasDiscount ? finalPrice.toStringAsFixed(0) : mainPrice}",
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          color: Colors.orangeAccent,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      const Icon(
                                                        Icons.star,
                                                        color: Colors.amber,
                                                        size: 18,
                                                      ),
                                                      Text(
                                                        " ${data['rating']}",
                                                        style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if(hasDiscount)
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 8),
                                        decoration: const BoxDecoration(
                                          color: Colors.redAccent,
                                          borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(15),
                                            bottomLeft: Radius.circular(15),
                                          )
                                        ),
                                        child: Text(
                                          "${discountPercent.toStringAsFixed(0)}% OFF",
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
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
          ),
        ],
      ),
    );
  }
}



/*
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_manu_admin_panal/services/manu_services/manu_cloudinary_services.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../models/manu_item_model.dart'; // apnar project structure onujayi path thik korben
import 'manu_upload_screen.dart';

class ManuItemScreen extends StatefulWidget {
  const ManuItemScreen({super.key});

  @override
  State<ManuItemScreen> createState() => _ManuItemScreenState();
}

class _ManuItemScreenState extends State<ManuItemScreen> {
  FilePickerResult? _filePickerResult;
  String selectedCategory = "All";

  void _openFilePicker() async {
    FilePickerResult? result = await FilePicker.pickFiles(
      type: FileType.image,
      withData: true,
    );

    setState(() {
      _filePickerResult = result;
    });

    if (_filePickerResult != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => manuUploadScreen(),
          settings: RouteSettings(arguments: _filePickerResult),
        ),
      );
    }
  }

  //Edit / Delete
  void _showEditDeleteDialog(BuildContext context, ManuItemModel item) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Manage Item",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 10),
                Text(
                  "What do you want to do with '${item.name}'?",
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),

                //edit / delete button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade400,
                      ),
                      onPressed: () {
                        Navigator.pop(context);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => manuUploadScreen(
                              isEdition: true,
                              docId: item.docId,
                              existingData: item.toMap(),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.edit, color: Colors.white),
                      label: const Text(
                        "Edit",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade400,
                      ),
                      onPressed: () {
                        _deleteItem(item.docId, item.publicId);
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.delete, color: Colors.white),
                      label: const Text(
                        "delete",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  //delete function
  void _deleteItem(String docId, String publicId) async {
    bool cloudDeleted = await deleteManuItemCloudinary(publicId);

    if (cloudDeleted) {
      await FirebaseFirestore.instance
          .collection('manu_item')
          .doc(docId)
          .delete();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Item Delete Successfully")));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to delete from Cloudinary")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Manu Item Screen", style: TextStyle(fontSize: 25)),
        backgroundColor: Colors.blue.shade300,
      ),
      backgroundColor: Colors.blueGrey.shade50,

      body: Column(
        children: [
          //Category section
          StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection('manu_item')
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox();

              Set<String> categorySet = {"All"};
              for (var doc in snapshot.data!.docs) {
                var data = doc.data() as Map<String, dynamic>;
                if (data['category'] != null &&
                    data['category'].toString().isNotEmpty) {
                  categorySet.add(data['category']);
                }
              }
              List<String> categories = categorySet.toList();

              return Container(
                height: 60,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedCategory == categories[index];
                    return GestureDetector(
                      onTap: () => setState(() {
                        selectedCategory = categories[index];
                      }),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.orange : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 4),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),

          //Item list
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: selectedCategory == 'All'
                        ? FirebaseFirestore.instance
                              .collection('manu_item')
                              .orderBy('created_at', descending: true)
                              .snapshots()
                        : FirebaseFirestore.instance
                              .collection('manu_item')
                              .where('category', isEqualTo: selectedCategory)
                              .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return const Center(child: Text("No item found"));
                      }
                      final items = snapshot.data!.docs;

                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(12, 12, 12, 150),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          ManuItemModel item =
                              ManuItemModel.fromFirestore(items[index]);

                          return GestureDetector(
                            onLongPress: () =>
                                _showEditDeleteDialog(context, item),
                            child: Card(
                              elevation: 3,
                              margin: const EdgeInsets.only(bottom: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),

                              child: Stack(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Row(
                                      children: [

                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: CachedNetworkImage(
                                            imageUrl: item.imageUrl,
                                            width: 90,
                                            height: 90,
                                            fit: BoxFit.cover,
                                            fadeInDuration: Duration.zero,
                                            fadeOutDuration: Duration.zero,
                                            placeholder: (context, url) => Container(
                                              width: 90,
                                              height: 90,
                                              color: Colors.grey.shade200,
                                            ),
                                            errorWidget: (context, url, error) => const Icon(
                                              Icons.fastfood,
                                              size: 50,
                                            ),
                                          ),
                                        ),

                                        const SizedBox(width: 15),

                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.name,
                                                style: TextStyle(
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),

                                              const SizedBox(height: 4),

                                              Text(
                                                item.description,
                                                maxLines: 1,
                                                overflow:
                                                    TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: 13,
                                                ),
                                              ),

                                              const SizedBox(height: 8),

                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      if (item.hasDiscount)
                                                        Text(
                                                          "Tk ${item.price}",
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 12,
                                                            color: Colors.red,
                                                            decoration:
                                                                TextDecoration
                                                                    .lineThrough,
                                                          ),
                                                        ),
                                                      Text(
                                                        "Tk ${item.hasDiscount ? item.finalPrice.toStringAsFixed(0) : item.price}",
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          color: Colors
                                                              .orangeAccent,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  
                                                  Row(
                                                    children: [
                                                      const Icon(
                                                        Icons.star,
                                                        color: Colors.amber,
                                                        size: 18,
                                                      ),
                                                      Text(
                                                        " ${item.rating}",
                                                        style:
                                                            const TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (item.hasDiscount)
                                    Positioned(
                                      top: 0,
                                      right: 0,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 13,
                                          vertical: 8,
                                        ),
                                        decoration: const BoxDecoration(
                                          color: Colors.redAccent,
                                          borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(15),
                                            bottomLeft: Radius.circular(15),
                                          ),
                                        ),
                                        child: Text(
                                          "${item.discount.toStringAsFixed(0)}% OFF",
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                Positioned(
                  bottom: 80,
                  right: 20,
                  child: FloatingActionButton(
                    backgroundColor: Colors.blue.shade200,
                    onPressed: () {
                      _openFilePicker();
                    },
                    child: Icon(Icons.add),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/