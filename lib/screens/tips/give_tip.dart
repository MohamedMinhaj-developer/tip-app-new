import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/constants/constants.dart';

import 'mobile/mobile.dart';

class GiveTips extends StatelessWidget {
  const GiveTips({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: universalPadding),
        child: ResponsiveSizer(
          builder: (context, orientation, screenType) {
            return const Mobile(); // Switch between Mobile and Tablet layouts here
            // if (screenType == ScreenType.mobile) return const Mobile();
            // return const Tablet();
          },
        ),
      ),
    );
  }
}
