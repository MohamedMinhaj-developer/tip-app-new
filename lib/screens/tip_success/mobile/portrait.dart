import 'package:flutter/material.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/components/tip_success/tip_success.dart';
import 'package:tipapp/constants/constants.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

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
        ThankYou(),
        SizedBox(height: 30),
        PrimaryAction(),
        SizedBox(height: universalPadding),
      ],
    );
  }
}
