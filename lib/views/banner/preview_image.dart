import 'package:flutter/material.dart';

class PreviewImage extends StatefulWidget {
  final String url;
  const PreviewImage({super.key, required this.url});

  @override
  State<PreviewImage> createState() => _PreviewImageState();
}

class _PreviewImageState extends State<PreviewImage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Preview Image",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold
            ),
          ),
          backgroundColor: Colors.grey.shade100,
        ),

      body: Padding(
        padding: const EdgeInsets.only(left: 5,right: 5),
        child: Center(
          child: Image.network(
            widget.url,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
