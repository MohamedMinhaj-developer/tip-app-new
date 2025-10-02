import 'package:flutter/material.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/components/qr/tipper/tipper.dart';
import 'package:tipapp/constants/constants.dart';

class Tipper extends StatelessWidget {
  const Tipper({super.key});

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
        Scanner(),
        SizedBox(height: 30),
        PrimaryAction(),
        SizedBox(height: 20),
        Subtitle(),
        SizedBox(height: universalPadding),
      ],
    );
  }
}
