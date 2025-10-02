import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../state/auth/sign_up/sign_up_bloc.dart' as signUp;
import '../../../state/profile/profile_bloc.dart' as profile;
import '../branding.dart';

enum AppBarBlocType { profile, signUp }

class CustomAppBarRow2 extends StatelessWidget {
  final String? title;
  final bool isProfileScreen;
  final bool navigateToPrevious;
  final AppBarBlocType? blocType;
  final bool showEditButton;
  final bool showDeleteButton;
  final bool editMode;

  const CustomAppBarRow2({
    this.title,
    this.isProfileScreen = false,
    this.navigateToPrevious = false,
    this.blocType,
    this.showEditButton = true,
    this.showDeleteButton = false,
    this.editMode = false,
  });

  double _getTopPadding(BuildContext context) {
    if (Platform.isIOS) {
      double screenWidth = MediaQuery.of(context).size.width;
      if (screenWidth >= 430) {
        return 25.0; // Extra-Large: 6.7 inches+
      } else if (screenWidth >= 390) {
        return 20.0; // Large: 6.1–6.5 inches
      }
    }
    return 15.0; // Default for other devices
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: _getTopPadding(context),
        bottom: 10.0,
        left: 10.0,
        right: 10.0,
      ),
      child: Container(
        height: 150.0,
        color: Colors.transparent,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                if (navigateToPrevious) {
                  Navigator.pop(context);
                } else {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/home',
                    (route) => false,
                  );
                }
              },
            ),
            SizedBox(width: isProfileScreen ? 20 : 0),
            const Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 25),
                child: Center(child: Branding()),
              ),
            ),
            SizedBox(width: isProfileScreen ? 0 : 40),
            Padding(
              padding: EdgeInsets.only(top: 10),
              child: isProfileScreen && showEditButton
                  ? TextButton(
                      onPressed: () {
                        if (editMode) {
                          Navigator.pushNamed(context, '/delete-account');
                        } else {
                          if (blocType == AppBarBlocType.profile) {
                            context
                                .read<profile.ProfileBloc>()
                                .add(profile.ToggleEditMode(editMode: true));
                          } else if (blocType == AppBarBlocType.signUp) {
                            context
                                .read<signUp.SignUpBloc>()
                                .add(signUp.ToggleEditMode());
                          }
                        }
                      },
                      child: Text(
                        editMode ? 'Delete' : 'Edit',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: editMode ? Colors.red : Colors.black,
                                ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
