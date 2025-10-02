import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';

import 'mobile/mobile.dart';

class DeleteAccount extends StatelessWidget {
  const DeleteAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                CustomAppBar(
                  onBackPress: Navigator.of(context).pop,
                ),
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
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
