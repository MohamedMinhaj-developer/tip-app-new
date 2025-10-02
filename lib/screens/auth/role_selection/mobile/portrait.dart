import 'package:flutter/material.dart';
import 'package:tipapp/components/auth/role_selection/role_selection.dart';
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
        SizedBox(height: 30),
        PageTitle(),
        SizedBox(height: 40),
        Selector(),
        SizedBox(height: universalPadding),
      ],
    );
  }
}
