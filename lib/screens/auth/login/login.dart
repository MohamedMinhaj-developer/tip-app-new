import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/login/login_bloc.dart';

import '../../../components/common/core/appbar.dart';
import 'mobile/mobile.dart';
// import 'tablet/tablet.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const CustomAppBar(showNotifications: false),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                BlocProvider(
                  create: (context) => LoginBloc(),
                  child: MediaQuery.removePadding(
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
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
