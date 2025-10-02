import 'package:flutter/material.dart';
import 'package:tipapp/components/auth/password_reset/password_reset_verify/password_reset_verify.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/constants/constants.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Branding(
          width: 120.0,
          height: 120.0,
        ),
        SizedBox(height: 20),
        PageTitle(),
        SizedBox(height: 30),
        OTPInput(),
        SizedBox(height: 25),
        PrimaryAction(),
        SizedBox(height: 15),
        ResendPrompt(),
        SizedBox(height: universalPadding),
      ],
    );
  }
}
