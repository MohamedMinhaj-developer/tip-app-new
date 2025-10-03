// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:responsive_sizer/responsive_sizer.dart';
// import 'package:tipapp/components/common/core/core.dart';
// import 'package:tipapp/constants/constants.dart';

// import '../../../state/auth/auth_bloc.dart';
// import 'mobile/mobile.dart';

// class RoleSelection extends StatelessWidget {
//   const RoleSelection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           CustomAppBar(
//             onBackPress: () {
//               context.read<AuthBloc>().add(Logout(context, navigate: false));
//               // Navigator.of(context).pop();
//               if (Navigator.canPop(context)) {
//                 Navigator.pop(context);
//               }
//             },
//           ),
//           SliverList(
//             delegate: SliverChildListDelegate(
//               [
//                 MediaQuery.removePadding(
//                   context: context,
//                   removeTop: true,
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: universalPadding),
//                     child: ResponsiveSizer(
//                         builder: (context, orientation, screenType) {
//                       return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
//                       // if (screenType == ScreenType.mobile) return const Mobile();
//                       // return const Tablet();
//                     }),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';

import 'mobile/mobile.dart';

class RoleSelection extends StatelessWidget {
  final bool isSignUpFlow;

  const RoleSelection({super.key, required this.isSignUpFlow});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            CustomAppBar(
              onBackPress: isSignUpFlow
                  ? () {
                      // context
                      //     .read<AuthBloc>()
                      //     .add(Logout(context, navigate: false));
                      if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      }
                    }
                  : null,
              showNotifications: false,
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
                      }),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
