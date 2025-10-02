import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/common/branding.dart';

import '../../../components/common/core/buttons/rounded_text_button/rounded_text_button.dart';
import '../../../components/common/core/buttons/rounded_text_button/variants.dart';
import '../../../components/profile/profile_image.dart';
import '../../../config/themes/colors.dart';
import '../../../services/user/model/user_role.dart';
import '../../../state/auth/auth_bloc.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AuthBloc, AuthState, UserRole?>(
      selector: (state) => state.activeRole,
      builder: (context, activeRole) {
        return Column(
          children: [
            const Branding(),
            const SizedBox(height: 30),
            const Text(
              "Delete Account",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.systemRedcolor),
            ),
            const SizedBox(height: 10),
            const ProfileImageDelete(),
            const SizedBox(height: 15),
            const Center(
              child: Text(
                "Deleting your account will remove all of your \n information from our database.\n This cannot be undone",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Center(
              child: Text(
                "Are you sure you want to Delete this \n account?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 30),
            RoundedTextButton(
              "Delete",
              color: AppColors.systemRedColorForSP,
              onPressed: () {
                context.read<AuthBloc>().add(DeleteAccount(context));
              },
            ),
            const SizedBox(height: 15),
            RoundedTextButton(
              "Cancel",
              type: ButtonType.secondary,
              onPressed: () {
                Navigator.of(context).pop();
              },
              textColor: activeRole == UserRole.SERVICE_PROVIDER
                  ? AppColors.systemRedColorForSP
                  : AppColors.systemBlueColorForTipper,
              outlineColor: activeRole == UserRole.SERVICE_PROVIDER
                  ? AppColors.systemRedColorForSP
                  : AppColors.systemBlueColorForTipper,
            ),
          ],
        );
      },
    );
  }
}
