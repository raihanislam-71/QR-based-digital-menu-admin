import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'dart:io';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrGeneratorScreen extends StatefulWidget {
  const QrGeneratorScreen({super.key});

  @override
  State<QrGeneratorScreen> createState() => _QrGeneratorScreenState();
}

class _QrGeneratorScreenState extends State<QrGeneratorScreen> {
  final GlobalKey globalKey = GlobalKey();

  TextEditingController tableNumber = TextEditingController();

  String qrData = "";

  @override
  void initState() {
    super.initState();
  }

  Future<void> _shareQrCode() async{
    try{
      RenderRepaintBoundary boundary = globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      final directory = await getTemporaryDirectory();
      final imagePath = await File('${directory.path}/qr_table${tableNumber.text}.png').create();
      await imagePath.writeAsBytes(pngBytes);

      await Share.shareXFiles([XFile(imagePath.path)],text: 'table ${tableNumber.text} QR code');

    }catch(e){
      print("Error sharing QR code: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "QR Generator Screen",
          style: TextStyle(fontSize:24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        foregroundColor: Colors.black,
        backgroundColor: Colors.blue.shade300
      ),
      backgroundColor: Colors.blueGrey.shade50,

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 70),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("Table Number : ",style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
                    Expanded(
                      child: SizedBox(
                        width: 250,
                        child: TextField(
                          controller: tableNumber,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: "Enter Table Number",
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (value) {
                            setState(() {
                              if (value.isNotEmpty) {
                                qrData = "https://digitalmanu.com?table=$value";
                              } else {
                                qrData = "";
                              }
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 70,),
            Text("Generate QR Code",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 50),
            RepaintBoundary(
              key: globalKey,
              child: Center(
                child: Container(
                  width: 300,
                  height: 300,
                  padding: const EdgeInsets.only(top: 20,left: 7,right: 7),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        qrData.isEmpty
                            ? Container(

                              color: Colors.white,
                              child: Center(
                                child: Text(
                                    "QR Code",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                              ),
                            )
                            : QrImageView(
                                data: qrData,
                                version: QrVersions.auto,
                                size:250,
                                padding: const EdgeInsets.all(0),
                              ),
                        const SizedBox(height: 1,),
                        if(tableNumber.text.isNotEmpty)
                          Text(
                            "Table = ${tableNumber.text}",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 50,),

            ElevatedButton.icon(
              onPressed: qrData.isEmpty ? null : _shareQrCode,
              icon: Icon(Icons.share),
              label: Text("Share QR Code"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade400,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30,vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
