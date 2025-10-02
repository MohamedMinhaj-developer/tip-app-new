// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// import '../../../state/notification/notification_bloc.dart'; // Import NotificationBloc
// import '../../../state/profile/profile_bloc.dart';
// import '../branding.dart';

// class CustomAppBarRow extends StatelessWidget {
//   final String? title;
//   final VoidCallback? onBackArrowPressed;
//   final VoidCallback? onNotificationPressed;
//   final bool isProfileScreen;

//   const CustomAppBarRow({
//     this.title,
//     this.onBackArrowPressed,
//     this.onNotificationPressed,
//     this.isProfileScreen = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(
//         top: 25.0,
//         bottom: 10.0,
//         right: 10.0,
//         left: 10.0,
//       ),
//       child: Container(
//         height: 130.0, // AppBar height
//         color: Colors.transparent, // Background color
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Back arrow
//             IconButton(
//               icon: Padding(
//                 padding: const EdgeInsets.only(top: 20),
//                 child: SvgPicture.asset(
//                   'assets/images/svg/back_arrow.svg',
//                   height: 24,
//                   width: 24,
//                 ),
//               ),
//               onPressed: () {
//                 Navigator.pop(context, false);
//               },
//             ),
//             // Branding (title) widget
//             const Expanded(
//               child: Padding(
//                 padding: EdgeInsets.only(top: 25),
//                 child: Center(
//                   child: Branding(),
//                 ),
//               ),
//             ),
//             // Conditional logic for profile screen
//             Padding(
//               padding: EdgeInsets.only(top: 20),
//               child: isProfileScreen
//                   ? TextButton(
//                       onPressed: () {
//                         // Dispatch the event to set editMode to true
//                         context
//                             .read<ProfileBloc>()
//                             .add(ToggleEditMode(editMode: true));
//                       },
//                       child: Text(
//                         'Edit',
//                         style: Theme.of(context).textTheme.headlineSmall,
//                       ),
//                     )
//                   : BlocBuilder<NotificationBloc, NotificationState>(
//                       builder: (context, state) {
//                         return IconButton(
//                           icon: Stack(
//                             children: [
//                               SvgPicture.asset(
//                                 'assets/images/svg/Notifications.svg',
//                                 height: 24,
//                                 width: 24,
//                               ),
//                               if (state.hasUnreadNotifications())
//                                 Positioned(
//                                   right: 0,
//                                   top: 0,
//                                   child: Container(
//                                     padding: const EdgeInsets.all(2),
//                                     width: 6,
//                                     height: 6,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.red,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 ),
//                             ],
//                           ),
//                           onPressed: () {
//                             Navigator.pushNamed(context, '/notifications');
//                           },
//                         );
//                       },
//                     ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../state/notification/notification_bloc.dart'; // Import NotificationBloc
import '../../../state/profile/profile_bloc.dart';
import '../branding.dart';

class CustomAppBarRow extends StatelessWidget {
  final String? title;
  final VoidCallback? onBackArrowPressed;
  final VoidCallback? onNotificationPressed;
  final bool isProfileScreen;

  const CustomAppBarRow({
    this.title,
    this.onBackArrowPressed,
    this.onNotificationPressed,
    this.isProfileScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    final textScaleFactor = MediaQuery.of(context).textScaleFactor;
    final containerHeight = textScaleFactor > 1.0 ? 150.0 : 130.0;

    return Padding(
      padding: const EdgeInsets.only(
        top: 25.0,
        bottom: 10.0,
        right: 10.0,
        left: 10.0,
      ),
      child: Container(
        height: containerHeight, // Adjusted AppBar height
        color: Colors.transparent, // Background color
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back arrow
            IconButton(
              icon: Padding(
                padding: const EdgeInsets.only(top: 20),
                child: SvgPicture.asset(
                  'assets/images/svg/back_arrow.svg',
                  height: 24,
                  width: 24,
                ),
              ),
              onPressed: () {
                Navigator.pop(context, false);
              },
            ),
            // Branding (title) widget
            const Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 25),
                child: Center(
                  child: Branding(),
                ),
              ),
            ),
            // Conditional logic for profile screen
            Padding(
              padding: EdgeInsets.only(top: 20),
              child: isProfileScreen
                  ? TextButton(
                      onPressed: () {
                        // Dispatch the event to set editMode to true
                        context
                            .read<ProfileBloc>()
                            .add(ToggleEditMode(editMode: true));
                      },
                      child: Text(
                        'Edit',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    )
                  : BlocBuilder<NotificationBloc, NotificationState>(
                      builder: (context, state) {
                        return IconButton(
                          icon: Stack(
                            children: [
                              SvgPicture.asset(
                                'assets/images/svg/Notifications.svg',
                                height: 24,
                                width: 24,
                              ),
                              if (state.hasUnreadNotifications())
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    width: 6,
                                    height: 6,
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, '/notifications');
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
