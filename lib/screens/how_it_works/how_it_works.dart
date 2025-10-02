import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/constants/constants.dart';

import 'mobile/mobile.dart';

class HowItWorks extends StatelessWidget {
  const HowItWorks({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate(
            [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: universalPadding),
                child: ResponsiveSizer(builder: (context, orientation, screenType) {
                  return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
                  // if (screenType == ScreenType.mobile) return const Mobile();
                  // return const Tablet();
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
