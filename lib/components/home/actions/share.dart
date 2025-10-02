import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Required to access asset images
import 'package:flutter_svg/flutter_svg.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tipapp/utils/size.dart';

class ShareAction extends StatelessWidget {
  const ShareAction({super.key});

  Future<void> _shareImage(BuildContext context) async {
    try {
      // Load the image from assets
      final ByteData imageData =
          await rootBundle.load('assets/images/qr-scan.png');
      final Uint8List bytes = imageData.buffer.asUint8List();

      // Save the image to a temporary directory
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/qr-scan.png');
      await file.writeAsBytes(bytes);

      // Share the image
      await Share.shareXFiles([XFile(file.path)], text: 'Scan this QR code!');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error sharing image: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _shareImage(context),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 35),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(100),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.25),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                "assets/images/svg/reviews.svg",
                width: 16 / responsiveScaleFactor,
                height: 16 / responsiveScaleFactor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
