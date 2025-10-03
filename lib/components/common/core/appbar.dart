import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/routes/routes.dart';

class CustomAppBar extends StatelessWidget {
  final bool settings;
  final bool showNotifications;
  final VoidCallback? onBackPress;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    this.onBackPress,
    this.settings = false,
    this.showNotifications = true,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      floating: true,
      scrolledUnderElevation: 0,
      expandedHeight: 70,
      backgroundColor: Colors.transparent,
      leading: onBackPress != null
          ? GestureDetector(
              onTap: onBackPress!,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(
                  Platform.isIOS ? Icons.arrow_back_ios : Icons.arrow_back,
                  color: AppColors.primary,
                ),
              ),
            )
          : null,
      automaticallyImplyLeading: false,
      actions: [
        if (settings)
          GestureDetector(
              onTap: () => Navigator.pushNamed(context, Routes.settings),
              child: const Icon(
                Icons.settings,
                color: AppColors.primary,
                size: 27,
              )),

        // Add Notification Icon
        if (showNotifications)
          GestureDetector(
            onTap: () {
              // Handle notification icon tap, e.g., navigate to a notifications page
              Navigator.pushNamed(
                  context, Routes.notifications); // Replace with your route
            },
            child: Padding(
              padding: const EdgeInsets.only(
                right: 18,
              ),
              child: SvgPicture.asset(
                'assets/images/svg/notifications.svg', // Path to your SVG file
                height: 24,
                width: 24,
                color: AppColors.primary, // Change the color if needed
              ),
            ),
          ),

        if (actions != null) ...actions!,
        if (settings || actions != null || showNotifications)
          const SizedBox(width: universalPadding),
      ],
    );
  }
}
