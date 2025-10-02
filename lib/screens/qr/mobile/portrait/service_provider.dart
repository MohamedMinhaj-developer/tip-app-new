import 'package:flutter/material.dart';
import 'package:tipapp/components/qr/service_provider/service_provider.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/constants/constants.dart';

class ServiceProvider extends StatelessWidget {
  const ServiceProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Branding(
          width: 108.0,
          height: 108.0,
          text: 'The Tipping App',
        ),
        SizedBox(height: 30),
        PageTitle(),
        SizedBox(height: 30),
        QRCode(),
        SizedBox(height: 30),
        ActionButtons(),
        SizedBox(height: universalPadding),
      ],
    );
  }
}
