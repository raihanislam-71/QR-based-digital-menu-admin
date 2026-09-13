/*
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Future<void> updateOrderStatus(
    String docId,
    String status,
    String message,
    String unavailableMsg,
    List updatedItems,
  ) async {
    await FirebaseFirestore.instance.collection('orders').doc(docId).update({
      'status': status,
      'estimatedTime': message,
      'unavailableMessage': unavailableMsg,
      'item': updatedItems,
    });
  }

  @override
  Widget build(BuildContext context) {
    DateTime twentyFourHoursAgo = DateTime.now().subtract(
      const Duration(hours: 24),
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Admin Dashboard",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade400,
      ),
      backgroundColor: Colors.blueGrey.shade50,

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('createdAt', isGreaterThan: twentyFourHoursAgo)
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No Orders found!",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }
          var orders = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              var order = orders[index].data() as Map<String, dynamic>;
              String docId = orders[index].id;
              String status = order['status'] ?? 'panding';
              String tableNumber = (order['tableNumber'] ?? 'N/A').toString();
              var items = order['item'] != null ? List.from(order['item']) : [];
              var totalPrice = order['totalPrice'] ?? 0;

              Color cardColor = status == 'panding'
                  ? Color.fromARGB(255, 250, 249, 232)
                  : Color.fromARGB(255, 214, 240, 217);

              return Card(
                color: cardColor,
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsetsGeometry.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          "Table No: ${order['tableNumber']}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Divider(thickness: 1),

                      if (items.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            "No items found in this order",
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                      ...items.map((item) {
                        // প্রতিটি আইটেমের ডাটা সেফলি নেওয়া
                        String itemName = item['name'] ?? 'Unknown Item';
                        int itemQty = item['quantity'] ?? 0;
                        double itemPrice = (item['price'] ?? 0).toDouble();

                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "$itemQty x  $itemName",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Tk ${itemPrice * itemQty}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      const Divider(),
                      SizedBox(height: 2,),
                      Text(
                        "Toral Price: Tk ${order['totalPrice']}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      if (status == 'panding')
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              onPressed: () =>
                                  _showProcessOrderDialog(docId, items),
                              child: const Text(
                                "Accept",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showProcessOrderDialog(String docId, List items) {
    List<dynamic> currentItem = List.from(items);
    List<dynamic> unavailableItems = [];
    TextEditingController timeController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text("Process Order"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Uncheck items that are NOT available : "),
                Divider(thickness: 1, color: Colors.black),
                ...items.map((item) {
                  return CheckboxListTile(
                    title: Text(item['name']),
                    value: !unavailableItems.contains(item['name']),
                    onChanged: (val) {
                      setDialogState(() {
                        if (val == false) {
                          unavailableItems.add(item['name']);
                        } else {
                          unavailableItems.remove(item['name']);
                        }
                      });
                    },
                  );
                }).toList(),
                const SizedBox(height: 15),
                TextField(
                  controller: timeController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Wait Time (Mins)",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade300,
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Cencel",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(width: 30),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade300,
                    ),
                    onPressed: () {
                      List finalItem = currentItem
                          .where(
                            (item) => !unavailableItems.contains(item['name']),
                          )
                          .toList();

                      String unavailableMsg = "";
                      if (unavailableItems.isNotEmpty) {
                        unavailableMsg =
                            "Sorry, ${unavailableItems.join(", ")} not available.";
                      }

                      String time = timeController.text.isNotEmpty
                          ? "${timeController.text} mins."
                          : "";

                      updateOrderStatus(
                        docId,
                        "accepted",
                        time,
                        unavailableMsg,
                        finalItem,
                      );
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Confirm Order",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
*/


import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isFirstLoad = true; 

  Future<void> updateOrderStatus(
    String docId,
    String status,
    String message,
    String unavailableMsg,
    List updatedItems,
  ) async {
    await FirebaseFirestore.instance.collection('orders').doc(docId).update({
      'status': status,
      'estimatedTime': message,
      'unavailableMessage': unavailableMsg,
      'item': updatedItems,
    });
  }

void _playNotificationSound() async {
    try {
      if (kIsWeb) {
        String audioUrl = "https://cdn.jsdelivr.net/npm/whatsapp-notification-sound@1.0.0/notification.mp3";
        await _audioPlayer.play(UrlSource(audioUrl));
      } else {
        FlutterRingtonePlayer().playNotification();
      }
    } catch (e) {
      print("Sound play error: $e");
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    DateTime twentyFourHoursAgo = DateTime.now().subtract(
      const Duration(hours: 24),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Admin Dashboard",
          style: TextStyle(fontSize:24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        foregroundColor: Colors.black,
        backgroundColor: Colors.orangeAccent.shade400,
      ),
      backgroundColor: Colors.blueGrey.shade50,

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('createdAt', isGreaterThan: twentyFourHoursAgo)
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            _isFirstLoad = false; 
            return const Center(
              child: Text(
                "No Orders found!",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            );
          }
          var orders = snapshot.data!.docs;

      
          if (snapshot.data!.docChanges.any((change) => change.type == DocumentChangeType.added)) {
            if (!_isFirstLoad) {
              _playNotificationSound(); 
            } else {
              _isFirstLoad = false; 
            }
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              var order = orders[index].data() as Map<String, dynamic>;
              String docId = orders[index].id;
              String status = order['status'] ?? 'panding';
              var items = order['item'] != null ? List.from(order['item']) : [];

              Color cardColor = status == 'panding'
                  ? const Color.fromARGB(255, 250, 249, 232)
                  : const Color.fromARGB(255, 214, 240, 217);

              return Card(
                color: cardColor,
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          "Table No: ${order['tableNumber']}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Divider(thickness: 1),

                      if (items.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            "No items found in this order",
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                      ...items.map((item) {
                        String itemName = item['name'] ?? 'Unknown Item';
                        int itemQty = item['quantity'] ?? 0;
                        double itemPrice = (item['price'] ?? 0).toDouble();

                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "$itemQty x  $itemName",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "Tk ${itemPrice * itemQty}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      const Divider(),
                      const SizedBox(height: 2,),
                      Text(
                        "Total Price: Tk ${order['totalPrice']}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      if (status == 'panding')
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              onPressed: () =>
                                  _showProcessOrderDialog(docId, items),
                              child: const Text(
                                "Accept",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showProcessOrderDialog(String docId, List items) {
    List<dynamic> currentItem = List.from(items);
    List<dynamic> unavailableItems = [];
    TextEditingController timeController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text("Process Order"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Uncheck items that are NOT available : "),
                const Divider(thickness: 1, color: Colors.black),
                ...items.map((item) {
                  return CheckboxListTile(
                    title: Text(item['name']),
                    value: !unavailableItems.contains(item['name']),
                    onChanged: (val) {
                      setDialogState(() {
                        if (val == false) {
                          unavailableItems.add(item['name']);
                        } else {
                          unavailableItems.remove(item['name']);
                        }
                      });
                    },
                  );
                }).toList(),
                const SizedBox(height: 15),
                TextField(
                  controller: timeController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Wait Time (Mins)",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade300,
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 30),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade300,
                    ),
                    onPressed: () {
                      List finalItem = currentItem
                          .where(
                            (item) => !unavailableItems.contains(item['name']),
                          )
                          .toList();

                      String unavailableMsg = "";
                      if (unavailableItems.isNotEmpty) {
                        unavailableMsg =
                            "Sorry, ${unavailableItems.join(", ")} not available.";
                      }

                      String time = timeController.text.isNotEmpty
                          ? "${timeController.text} mins."
                          : "";

                      updateOrderStatus(
                        docId,
                        "accepted",
                        time,
                        unavailableMsg,
                        finalItem,
                      );
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Confirm Order",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}