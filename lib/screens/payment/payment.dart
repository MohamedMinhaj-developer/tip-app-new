import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';

import '../../components/common/core/new_appbar.dart';
import 'mobile/mobile.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Check if arguments are passed
    final args = ModalRoute.of(context)?.settings.arguments as Map?;

    return Scaffold(
      body: Column(
        children: [

          Expanded(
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
