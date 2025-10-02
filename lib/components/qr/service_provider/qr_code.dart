import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/secrets.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class QRCode extends StatefulWidget {
  const QRCode({super.key});

  @override
  State<QRCode> createState() => _QRCodeState();
}

class _QRCodeState extends State<QRCode> {
  final GlobalKey _qrKey = GlobalKey();

  // Function to capture QR image and save to a file
  Future<void> _shareQRCode() async {
    try {
      final RenderRepaintBoundary boundary =
          _qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final byteData = await image.toByteData(format: ImageByteFormat.png);
      final bytes = byteData!.buffer.asUint8List();

      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/qr-code.png');
      await file.writeAsBytes(bytes);

      await Share.shareXFiles([XFile(file.path)],
          text: AppLocalizations.of(context)!.scanThisQrCode);
    } catch (e) {
      // Toast.error(AppLocalizations.of(context)!.errorSharingQR);
    }
  }

  // Function to download the QR code to gallery
  Future<void> _downloadQR() async {
    if (context.mounted) {
      final result = await ImageGallerySaverPlus.saveImage(
        await bufferFromRepaintBoundary(
            _qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary),
        name: AppLocalizations.of(context)!.tipappQRCode,
      );
      if (result != null && result['isSuccess']) {
        Toast.success(AppLocalizations.of(context)!.qrDownloadedSuccessfully);
      } else {
        Toast.error(AppLocalizations.of(context)!.errorDownloadingQR);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double qrSize = 280.0;
    double paddingHorizontal = 40;
    double paddingVertical = 33;

    if (Platform.isIOS) {
      if (screenWidth <= 375) {
        // Small iPhones (4.0–4.7 inches)
        qrSize = 260.0;
        paddingHorizontal = 20;
        paddingVertical = 20;
      } else if (screenWidth <= 414) {
        // Medium iPhones (5.0–5.8 inches)
        qrSize = 270.0;
        paddingHorizontal = 30;
        paddingVertical = 25;
      } else if (screenWidth <= 430) {
        // Large iPhones (6.1–6.5 inches)
        qrSize = 280.0;
      } else {
        // Extra-Large iPhones (6.7 inches+)
        qrSize = 320.0;
      }
    }

    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: paddingHorizontal,
            vertical: paddingVertical,
          ),
          decoration: BoxDecoration(
            color: AppColors.systemWhite,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.systemWhite,
              width: 2.0,
            ),
          ),
          child: RepaintBoundary(
            key: _qrKey,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.systemWhite,
                borderRadius: BorderRadius.circular(8),
              ),
              child: QrImageView(
                data:
                    "${Secrets.webUrl}/tip-provider/tip/${context.read<AuthBloc>().state.currentUser!.keyCloakID}",
                version: QrVersions.auto,
                size: qrSize,
                embeddedImageStyle: const QrEmbeddedImageStyle(
                  size: Size(80, 90),
                ),
                dataModuleStyle: const QrDataModuleStyle(
                  color: Colors.red,
                  dataModuleShape: QrDataModuleShape.square,
                ),
                eyeStyle: const QrEyeStyle(
                  color: Colors.red,
                  eyeShape: QrEyeShape.square,
                ),
                errorCorrectionLevel: QrErrorCorrectLevel.H,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CircleAvatar(
              radius: 23,
              backgroundColor: AppColors.systemWhite,
              child: IconButton(
                icon: SvgPicture.asset("assets/images/svg/download.svg"),
                onPressed: _downloadQR,
              ),
            ),
            const SizedBox(width: 16),
            CircleAvatar(
              radius: 23,
              backgroundColor: AppColors.systemWhite,
              child: IconButton(
                icon: SvgPicture.asset("assets/images/svg/share.svg"),
                onPressed: _shareQRCode,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
