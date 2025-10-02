import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/home/home.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/user/model/user_role.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

import '../../../components/qr/service_provider/qr_code.dart';
import '../../../services/core/cache.service.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  double getResponsiveScale(BuildContext context) {
    if (Platform.isIOS) {
      double screenWidth = MediaQuery.of(context).size.width;
      if (screenWidth <= 375) {
        return 0.9; // Small iPhones (4.0–4.7 inches)
      } else if (screenWidth > 375 && screenWidth <= 414) {
        return 1.0; // Medium iPhones (5.0–5.8 inches)
      } else if (screenWidth > 414 && screenWidth <= 430) {
        return 1.1; // Large iPhones (6.1–6.5 inches)
      } else {
        return 1.2; // Extra-Large iPhones (6.7 inches+)
      }
    }
    return 1.0; // Default scale for Android
  }

  @override
  Widget build(BuildContext context) {
    double scaleFactor = getResponsiveScale(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: (Platform.isIOS ? 25 : 30) * scaleFactor),
        const Welcome(),
        SizedBox(height: (Platform.isIOS ? 20 : 30) * scaleFactor),
        BlocBuilder<AuthBloc, AuthState>(
          buildWhen: (previous, current) =>
              previous.activeRole != current.activeRole,
          builder: (context, state) {
            double sizeBoxHeight = state.activeRole == UserRole.SERVICE_PROVIDER
                ? (Platform.isIOS ? 22 : 30) * scaleFactor
                : (Platform.isIOS ? 32 : 56) *
                    scaleFactor; // 48 used before for android

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ElevatedButton(
                //     onPressed: () {
                //       CacheService.getUserRole();
                //     },
                //     child: Text('test')),
                if (state.activeRole == UserRole.SERVICE_PROVIDER)
                  const QRCode()
                else
                  const QRAction(),
                SizedBox(height: sizeBoxHeight),
                const Row(
                  children: [
                    Expanded(child: TipAction()),
                    SizedBox(width: universalPadding),
                    Expanded(child: ReviewAction()),
                  ],
                ),
              ],
            );
          },
        ),
        SizedBox(height: universalPadding * scaleFactor),
      ],
    );
  }
}
