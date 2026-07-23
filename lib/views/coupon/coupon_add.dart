
import 'dart:convert'; 
import 'package:googleapis_auth/auth_io.dart' as auth; 
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CouponAdd extends StatefulWidget {
  const CouponAdd({super.key});

  @override
  State<CouponAdd> createState() => _CouponAddState();
}

class _CouponAddState extends State<CouponAdd> {
  TextEditingController nameController = TextEditingController();
  TextEditingController typeController = TextEditingController();
  TextEditingController codeController = TextEditingController();
  TextEditingController totalLimitController = TextEditingController();
  TextEditingController perUserLimitController = TextEditingController();
  TextEditingController minOrderController = TextEditingController();
  TextEditingController startController = TextEditingController();
  TextEditingController endController = TextEditingController();
  TextEditingController discountValueController = TextEditingController();
  String selectedDiscountType = "Amount";
  String selectedMinOrderType = "Amount";
  DateTime? rawStartDate;
  DateTime? rawEndDate;


  
  Future<void> sendFCMNotification(String title, String body) async {

    // ১. আপনার ফায়ারবেস কনসোলের Service Account থেকে পাওয়া তথ্য এখানে দিন
    // final serviceAccountCredentials = auth.ServiceAccountCredentials.fromJson({
    //   "type": "service_account",
    //   "project_id": "YOUR_PROJECT_ID", // এখানে আপনার প্রজেক্ট আইডি দিন (যেমন: digital-manu-fce86)
    //   "private_key": "-----BEGIN PRIVATE KEY-----\nYOUR_PRIVATE_KEY_HERE\n-----END PRIVATE KEY-----\n", // আপনার প্রাইভেট কী
    //   "client_email": "YOUR_CLIENT_EMAIL@YOUR_PROJECT.iam.gserviceaccount.com", // ক্লায়েন্ট ইমেইল
    // });

    // Ai data kono jaigai share kora jabe na


    final serviceAccountCredentials = auth.ServiceAccountCredentials.fromJson({
      "type": "service_account",
      "project_id": "digital-manu-fce86", 
      "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDBhtrZUfeN4ajP\nQxmHiRnSzboWvSbKB6HjEihbFEDphvOJ0+jvpk6kGsLy4qi7KNCKKDsvNPCCOLLS\nBUYZzoN1TvYklNmqyXlCwQM1Xx+P+Ei0J9z9MJfs/dN9qGp5TPtJMpz+NmekfjsZ\nIYJ0IIE/toBERryCicJMrsABM554TFT+KK3rqy6AK//wsVs2YTiHwhrvIMFzqI7b\naIPf5rM3znpuXL88rxs9tFFZ+PbASZJUfs5K7W/ed4oHi9ZPVnxITzw80MM9jS35\nMOS6YrQVLvjssdZVgGkPsCr/c30kWnxc0mg/NkX2syHRb0rIEPOU1bo8gRAYQa1u\nU7TtxbWDAgMBAAECggEAGnMQ5BTEzbpitPkJuzFsuxfs8ACoFYKXiI5Jv7Dz8jbE\ngDjbJC3Jn7ocnM+HmhTI86jt9dS5bkLLhdK8svg7lUPWdkd1vFbO4OW6R4gZqzaW\n0TCFjoEesoA6cHkdHDj+OxHUzRWocp3h+9xNlQuAPrH1s98rEng7evmDOmbQqMYg\n2mxJcyyIrLwPb8b/CpdC/M/ceKIKbqWExQ/EtDOIYEe5+mcBCj5YPu/UmFInN3IR\ni13t83AYbut+znlSAIbC7OkSktlortq3N+igBvgoLDK5Yg5+xQL8LQvjD/kHrRk8\nrpEjOqxHieJNgW69ohFqMyX8zq7d3+NvBkTU65qRsQKBgQDz+uJ8y8gMyHxrS4gw\nbXUG4aEsvDSIT/JzIzcz7igC6Sd9wuzrnOVoAXlN50IQZBE8Y81QTuZllRzM58WR\nkPynEsX3znToaPDZSpB5w9u3euztwAcrlDv0q7OzznRqCvDinilB2ZqT9dBJtx+3\nbGadR4XVpSu3QbZW3bo2uugYGQKBgQDLD6VQJn1qkBSGGiFl9ZYIxqh7Z0wNrT6Z\nZvM2ZM4ib78EJ3qWy/aO7eqZlGssZShjRmw7NXIFxTKtD/6AmLdsNkAzUDTTl4zd\ny8FQ/pT1cnnnI94A4jMhE3jC4L0BYBiFxbJjMbDINMsyT91V4sQx/O/crwH9KD+h\nK3SeOb1d+wKBgQDCP1MnbM9fbhexDTfm5p6v1eAOz+E7TfuIM9d1nv14I81vUUxz\n4jy7a8D6h06P4jveys7iS48f/XIqqbUgykB9fHLlcxidGT/4oGcaqxc5o8MTHzoW\nNjTt/e5bD9qbuw5CPw42AVwSxTkKF6RG0yV3v0QM7y44/zZ/PpVNkc3LsQKBgQC2\nBqRuINK0P8vmGm5t86Q24b4OQR7P88j1wm+rBtoxzHIyyyD9JIE0xtlSKtWXymZV\n9771pIc93PP8ZyYBKOTjwA308aUpN+UyvX/hlxT4oVHdfS15JUwoDkhmiQdkwDu7\nTukGOnj6PzkXNLh4UPsGxHJQJSFnSjkfxNCZNbEnGQKBgQCb7ZJ0FBICzawdbpU0\nAr8lqlxUCGBNt86Wzy+mX1T240VKg9v8G5GhsBrM5NDALrpRg6S0RgaYMQmAVJSK\ng55QYye9MiO17aSl297KUGI5nlK8TW2ds6V9/ashZ1UzoyUZgZfRVlF6fOE/yk70\nG5cppmheNYHDP8biLWRxOoIBzw==\n-----END PRIVATE KEY-----\n",
      "client_email": "firebase-adminsdk-fbsvc@digital-manu-fce86.iam.gserviceaccount.com", 
      "client_id": "107387614536019855294",
    });

    final scopes = ['https://www.googleapis.com/auth/firebase.messaging'];

    try {
      var client = await auth.clientViaServiceAccount(serviceAccountCredentials, scopes);

      final String fcmUrl = 'https://fcm.googleapis.com/v1/projects/${serviceAccountCredentials.projectId}/messages:send';

      final message = {
        "message": {
          "topic": "all_users",
          "notification": {
            "title": title,
            "body": body,
          },
          "android": {
            "notification": {
              "click_action": "FLUTTER_NOTIFICATION_CLICK",
              "sound": "default"
            }
          }
        }
      };

      final response = await client.post(
        Uri.parse(fcmUrl),
        headers: {'content-type': 'application/json'},
        body: jsonEncode(message),
      );

      if (response.statusCode == 200) {
        print('FCM Push Notification Sent Successfully!');
      } else {
        print('FCM Error: ${response.body}');
      }
      client.close();
    } catch (e) {
      print('Error obtaining credentials or sending FCM: $e');
    }
  }


  Future<void> uploadCoupon() async {
    if (nameController.text.isEmpty ||
        typeController.text.isEmpty ||
        codeController.text.isEmpty ||
        discountValueController.text.isEmpty ||
        totalLimitController.text.isEmpty ||
        perUserLimitController.text.isEmpty ||
        minOrderController.text.isEmpty ||
        startController.text.isEmpty ||
        endController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      await FirebaseFirestore.instance.collection('coupons').add({
        'couponName': nameController.text,
        'couponType': typeController.text,
        'couponCode': codeController.text.trim().toUpperCase(),
        'discountType':selectedDiscountType,
        'discountValue':double.tryParse(discountValueController.text) ?? 0,
        'minOrderType':selectedMinOrderType,
        'minOrderValue':int.tryParse(minOrderController.text) ?? 0,
        'totalLimit': int.tryParse(totalLimitController.text) ?? 0,
        'perUserLimit': int.tryParse(perUserLimitController.text) ?? 0,
        "minOrder": int.tryParse(minOrderController.text) ?? 0,
        'startDate': rawStartDate,
        'endDate': rawEndDate,
        'status': true,
        'createdAt': FieldValue.serverTimestamp(),
      });

      String conditionText = selectedMinOrderType == "Amount"
          ? "Place an order of minimum ${minOrderController.text} Tk"
          : "complete at least ${minOrderController.text} orders";

      String discountText = selectedDiscountType == "Amount"
          ? "a flat discount of ${discountValueController.text} Tk"
          :"a ${discountValueController.text} % OFF discount";
      
      String notificationTitle = "🎁 New Offer ${nameController.text}";
      String notificationBody = "Starting from ${startController.text}, if you just $conditionText, you will get $discountText coupon! It will be automatically claimed to your account.";

      await FirebaseFirestore.instance.collection('notifications').add({
          'title':notificationTitle,
          'body':notificationBody,
          'createdAt': FieldValue.serverTimestamp(),
      });

      await sendFCMNotification(notificationTitle, notificationBody);

      Navigator.pop(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Coupon Uploaded & Offer Announced!"),duration: Duration(seconds: 2),));

      _clearForm();
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  void _clearForm() {
    nameController.clear();
    typeController.clear();
    codeController.clear();
    discountValueController.clear();
    totalLimitController.clear();
    perUserLimitController.clear();
    minOrderController.clear();
    startController.clear();
    endController.clear();
    setState(() {
      rawStartDate = null;
      rawEndDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Coupon add",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.grey.shade100,
      ),

      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text("Coupon Name: ",style: TextStyle(fontWeight: FontWeight.bold),),
              const SizedBox(height: 5),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: "Enter coupon name",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
        
              const SizedBox(height: 10),
              const Text("Coupon Type: ",style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              TextField(
                controller: typeController,
                decoration: InputDecoration(
                  hintText: "Enter customar type",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
        
              const SizedBox(height: 10),
              const Text("Coupon code: ",style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              TextField(
                controller: codeController,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                  hintText: "Enter coupon code",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 10,),
              const Text("Discount Type: ",style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Radio(
                    value: "Amount",
                    groupValue: selectedDiscountType,
                    onChanged: (val) => setState(() {
                      selectedDiscountType = val.toString();
                    }),
                  ),
                  const Text("Amount (Tk)",style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 20,),
                  Radio(
                    value: "Percentage",
                    groupValue: selectedDiscountType,
                    onChanged: (val) => setState(() {
                      selectedDiscountType = val.toString();
                    }),
                  ),
                  const Text("Percentage (%)",style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),

              const SizedBox(height: 10,),
              Text(selectedDiscountType == "Amount" ? "Discount  Amount (Tk)" : "Discount  Percentage (%)",style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 5,),
              TextField(
                controller: discountValueController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: selectedDiscountType == "Amount" ? "Enter taka" : "Enter percentage",
                    filled: true,
                    fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)
                  )
                ),
              ),

              const SizedBox(height: 10,),
              const Text("Min Order Type:", style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Radio(
                    value: "Amount",
                    groupValue: selectedMinOrderType,
                    onChanged: (val) {
                      setState(() {
                        selectedMinOrderType = val.toString();
                      });
                    },
                  ),
                  const Text("Amount (Tk)"),
                  const SizedBox(width: 20),
                  Radio(
                    value: "Order",
                    groupValue: selectedMinOrderType,
                    onChanged: (val) {
                      setState(() {
                        selectedMinOrderType = val.toString();
                      });
                    },
                  ),
                  const Text("Order Count"),
                ],
              ),

              const SizedBox(height: 10),

              Text(
                selectedMinOrderType == "Amount" ? "Min Order Amount (Tk)" : "Min Order Count",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              TextField(
                controller: minOrderController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: selectedMinOrderType == "Amount" ? "Enter min taka" : "Enter min orders",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 15),

              const SizedBox(height: 10),
              const Text("Total Coupon Limit: ",style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              TextField(
                controller: totalLimitController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Enter limit",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
        
              const SizedBox(height: 10),
              const Text("Per User Limit: ",style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              TextField(
                controller: perUserLimitController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Enter limit",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              const Text("Start Date: ",style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              TextField(
                controller: startController,
                readOnly: true,
                decoration: InputDecoration(
                  hintText: "Enter date",
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: const Icon(Icons.calendar_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2040),
                  );
        
                  if (pickedDate != null) {
                    setState(() {
                      rawStartDate = pickedDate;
                      startController.text =
                      "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                    });

                  }
                },
              ),
        
              const SizedBox(height: 10),
              const Text("End Date: ",style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              TextField(
                controller: endController,
                readOnly: true,
                decoration: InputDecoration(
                  hintText: "Enter date",
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: const Icon(Icons.calendar_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2040),
                  );

                  if (pickedDate != null) {
                    setState(() {
                      rawEndDate = pickedDate;
                      endController.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                    });
                  }
                },
              ),



              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade300,
                      ),
                      onPressed: () {
                        _clearForm();
                      },
                      child: const Text("Cancel",style: TextStyle(fontSize:18,color: Colors.white),),
                    ),
                  ),
        
                  const SizedBox(width: 50),
        
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade300,
                      ),
                      onPressed: () {
                        uploadCoupon();
                      },
                      child: const Text("Upload",style: TextStyle(fontSize:18,color: Colors.white),),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50,),
            ],
          ),
        ),
      ),
    );
  }
}
