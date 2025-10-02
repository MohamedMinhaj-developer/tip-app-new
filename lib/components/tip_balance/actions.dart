import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/buttons/rounded_text_button/variants.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/user/model/user_role.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

import '../../config/themes/colors.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AuthBloc, AuthState, UserRole?>(
      selector: (state) => state.activeRole,
      builder: (context, activeRole) {
        final bool isServiceProvider = activeRole == UserRole.SERVICE_PROVIDER;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: universalPadding),
          child: Column(
            children: [
              RoundedTextButton(
                AppLocalizations.of(context)!.withdraw,
                textColor: isServiceProvider ? AppColors.systemWhite : null,
                color: isServiceProvider ? AppColors.systemRedColorForSP : null,
                onPressed: () {
                  Toast.info(AppLocalizations.of(context)!
                      .thisFeatureIsCurrentlyInDevelopment);
                },
              ),
              const SizedBox(height: 8),
              RoundedTextButton(
                AppLocalizations.of(context)!.myWithdraws,
                type: ButtonType.secondary,
                textColor: isServiceProvider ? AppColors.systemWhite : null,
                color: isServiceProvider ? AppColors.systemRedColorForSP : null,
                onPressed: () {
                  Toast.info(AppLocalizations.of(context)!
                      .thisFeatureIsCurrentlyInDevelopment);
                },
              ),
              const SizedBox(height: universalPadding),
            ],
          ),
        );
      },
    );
  }
}
