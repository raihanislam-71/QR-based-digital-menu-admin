import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:digital_manu_admin_panal/views/coupon/coupon_add.dart';
import 'package:flutter/material.dart';

class CouponPage extends StatefulWidget {
  const CouponPage({super.key});

  @override
  State<CouponPage> createState() => _CouponPageState();
}

class _CouponPageState extends State<CouponPage> {
  Map<String, dynamic> getCouponLiveStatus(
    dynamic startData,
    dynamic endData,
    bool adminStatus,
  ) {
    if (adminStatus == false) {
      return {
        "text": "INACTIVE",
        "bgColor": Colors.red.shade50,
        "textColor": Colors.red,
      };
    }
    if (startData == null || endData == null) {
      return {
        "text": "ACTIVE",
        "bgColor": const Color(0xFFE8F5E9),
        "textColor": const Color(0xFF2E7D32),
      };
    }

    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);

    DateTime start = (startData as Timestamp).toDate();
    DateTime startDate = DateTime(start.year, start.month, start.day);

    DateTime end = (endData as Timestamp).toDate();
    DateTime endDate = DateTime(end.year, end.month, end.day);

    if (today.isBefore(startDate)) {
      return {
        "text": "UPCOMING",
        'bgColor': const Color(0xFFE8EAF6),
        "textColor": const Color(0xFF3F51B5),
      };
    } else if (today.isAfter(endDate)) {
      return {
        "text": "EXPIRED",
        "bgColor": const Color(0xFFFFEBEE),
        "textColor": const Color(0xFFB71C1C),
      };
    } else {
      return {
        "text": "ACTIVE",
        "bgColor": const Color(0xFFE8F5E9),
        "textColor": const Color(0xFF2E7D32),
      };
    }
  }

  //Delete
  void showDeleteDialog(String docId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Coupon?"),
        content: const Text(
          "Are you sure yo want to permanently remove this coupon",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              try {
                await FirebaseFirestore.instance
                    .collection('coupons')
                    .doc(docId)
                    .delete();
                if (mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Coupon deleted successfully"),duration: Duration(seconds: 2),),
                  );
                }
              } catch (e) {
                print("Delete Error: $e");
              }
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }

  String getRemainingDays(dynamic endDateData) {
    if (endDateData == null) return "No LIMIT";

    try {
      DateTime exprity = (endDateData as Timestamp).toDate();
      DateTime now = DateTime.now();

      DateTime expiryOnlyDate = DateTime(
        exprity.year,
        exprity.month,
        exprity.day,
      );
      DateTime nowOnlyDate = DateTime(now.year, now.month, now.day);
      Duration difference = expiryOnlyDate.difference(nowOnlyDate);

      if (difference.isNegative) {
        return "EXPIRED";
      } else if (difference.inDays == 0) {
        return "EXPIRES TODAY";
      } else if (difference.inDays == 1) {
        return "1 DAY LEFT";
      } else {
        return "${difference.inDays} DAYS LEFT";
      }
    } catch (e) {
      return "N/A";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Coupon offer",
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold,color: Colors.white),
        ),
        foregroundColor: Colors.black,
        backgroundColor: Colors.lightBlue.shade300,
      ),
      backgroundColor: Colors.grey.shade50,

      body: Stack(
        children: [
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('coupons')
                .orderBy('createdAt', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(
                  child: Text(
                    "No active coupons found.",
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.only(top: 10, bottom: 100),
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  var doc = snapshot.data!.docs[index];
                  Map<String, dynamic> coupon =
                      doc.data() as Map<String, dynamic>;
                  String docId = doc.id;

                  Map<String, dynamic> statusInfo = getCouponLiveStatus(
                    coupon['startDate'],
                    coupon['endDate'],
                    coupon['status'] ?? true,
                  );

                  return GestureDetector(
                    onLongPress: () => showDeleteDialog(docId),
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Color(0xFF212121),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                coupon['couponCode'] ?? "CODE",
                                style: const TextStyle(
                                  color: Color(0xFF8C9EFF),
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const Icon(
                                Icons.confirmation_num_outlined,
                                color: Colors.white30,
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            coupon['discountType'] == "Amount"
                                ? "${coupon['discountValue']} Tk Discount"
                                : "${coupon['discountValue']} % OFF",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _customChip(
                                coupon['couponType'] ?? "All User",
                                const Color(0xFFE8EAF6),
                                const Color(0xFF3F51B5),
                              ),
                              _customChip(
                                statusInfo['text'],
                                statusInfo['bgColor'],
                                statusInfo['textColor'],
                              ),
                              _customChip(
                                "Limit: ${coupon['perUserLimit']} Use",
                                const Color(0xFFFFF3E0),
                                const Color(0xFFE65100),
                              ),

                              _customChip(
                                getRemainingDays(coupon['endDate']),
                                const Color(0xFFFFEBEE),
                                const Color(0xFFB71C1C),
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
          Positioned(
            bottom: 100,
            right: 30,
            child: FloatingActionButton.extended(
              backgroundColor: Colors.blue.shade300,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CouponAdd()),
                );
              },
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                "Add New",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _customChip(String label, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
