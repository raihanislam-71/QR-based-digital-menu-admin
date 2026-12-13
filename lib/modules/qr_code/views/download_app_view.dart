import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../core/config/api_endpoints.dart';

class DownloadAppView extends StatelessWidget {
  const DownloadAppView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Center(
            child: Text(
              'Download App',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 50),
          QrImageView(
            data: ApiEndpoints.downloadAppUrl,
            version: QrVersions.auto,
            size: 350,
          ),
        ],
      ),
    );
  }
}
