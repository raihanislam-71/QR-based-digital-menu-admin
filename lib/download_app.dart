import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class DownloadApp extends StatefulWidget {
  const DownloadApp({super.key});

  @override
  State<DownloadApp> createState() => _DownloadAppState();
}

class _DownloadAppState extends State<DownloadApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text("Download App",style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold),)),
           
          SizedBox(height: 50,),
          QrImageView(
          data: "https://drive.google.com/file/d/1VaJED28N366Tglpxg7qRoqsoP2AL6wfx/view?usp=sharing",
          version: QrVersions.auto,
          size: 350,
        ),
        ],
      )
    );
  }
}