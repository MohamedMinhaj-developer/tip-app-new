import 'dart:io'; // Import this to check platform

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:tipapp/config/secrets.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

import '../../../config/themes/colors.dart';
import '../../../routes/routes.dart';

class QRAction extends StatefulWidget {
  const QRAction({super.key});

  @override
  State<QRAction> createState() => _QRActionState();
}

class _QRActionState extends State<QRAction> {
  final GlobalKey _qrKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    // Get screen width
    double screenWidth = MediaQuery.of(context).size.width;

    // Set default QR size, width, and height
    double qrSize = 225.0;
    double qrWidth = screenWidth * 0.6;
    double qrHeight = screenWidth * 0.65;

    // Adjust values for iOS Large screen size (6.1-6.5 inches)
    if (Platform.isIOS &&
        screenWidth >= 6.1 * 320.0 &&
        screenWidth <= 6.5 * 320.0) {
      qrSize = 210.0; // Set to 210.0 for iOS Large screens
      qrWidth = screenWidth * 0.4;
      qrHeight = screenWidth * 0.45;
    }

    // Set SizedBox height based on platform and screen size
    double sizedBoxHeight = (Platform.isIOS &&
            screenWidth >= 6.1 * 320.0 &&
            screenWidth <= 6.5 * 320.0)
        ? 5.0 // 10 for iOS Large screens
        : 18.0; // 18 for other platforms

    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) =>
          previous.activeRole != current.activeRole,
      builder: (context, state) {
        return Container(
          width: screenWidth,
          padding: EdgeInsets.all(
            Platform.isIOS && MediaQuery.of(context).size.width > 600
                ? 10.0
                : universalPadding * 2,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.25),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              SizedBox(
                width: qrWidth, // Use dynamic width
                height: qrHeight, // Use dynamic height
                child: state.activeRole == UserRole.SERVICE_PROVIDER
                    ? RepaintBoundary(
                        key: _qrKey,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color:
                                  Colors.black, // Set the border color to black
                              width: 2.0, // Adjust the border width as needed
                            ),
                          ),
                          child: ShaderMask(
                            shaderCallback: (bounds) {
                              return const LinearGradient(
                                colors: [
                                  AppColors.systemBrown,
                                  AppColors.systemRedcolor,
                                  AppColors.systemRed
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ).createShader(bounds);
                            },
                            blendMode: BlendMode.srcIn,
                            child: QrImageView(
                              data:
                                  "${Secrets.webUrl}/tip-provider/tip/${context.read<AuthBloc>().state.currentUser!.keyCloakID}",
                              version: QrVersions.auto,
                              size: qrSize, // Use the dynamic qrSize
                              embeddedImageStyle: const QrEmbeddedImageStyle(
                                size: Size(80, 90),
                              ),
                              errorCorrectionLevel: QrErrorCorrectLevel.H,
                            ),
                          ),
                        ),
                      )
                    : GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushNamed(Routes.qr);
                        },
                        child: Image.asset(
                          "assets/images/qr-scan1.png",
                        ),
                      ),
              ),
              SizedBox(height: sizedBoxHeight), // Conditional SizedBox height
              Text(
                "Scan QR Code",
                style: Theme.of(context)
                    .textTheme
                    .headlineLarge!
                    .copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );
      },
    );
  }
}
