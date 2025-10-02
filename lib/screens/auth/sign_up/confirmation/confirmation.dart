import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/constants/constants.dart';

import '../../../../components/common/core/new_appbar2.dart';
import 'mobile/mobile.dart';

class SignUpConfirmation extends StatelessWidget {
  const SignUpConfirmation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(130),
        child: CustomAppBarRow2(
          navigateToPrevious: true,
          blocType: AppBarBlocType.signUp,
          isProfileScreen: true,
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: universalPadding),
                      child: ResponsiveSizer(
                          builder: (context, orientation, screenType) {
                        return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
                        // if (screenType == ScreenType.mobile) return const Mobile();
                        // return const Tablet();
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
