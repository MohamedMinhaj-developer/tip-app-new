import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/services/user/model/user_role.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) =>
          previous.activeRole != current.activeRole,
      builder: (context, authState) {
        final buttonColor = authState.activeRole == UserRole.SERVICE_PROVIDER
            ? AppColors.systemRedColorForSP
            : AppColors.systemBlueColorForTipper;

        return BlocBuilder<SignUpBloc, SignUpState>(
          buildWhen: (previous, current) => previous.loading != current.loading,
          builder: (context, signUpState) {
            return Column(
              children: [
                RoundedTextButton(
                  AppLocalizations.of(context)!.next,
                  loading: signUpState.loading,
                  disabled: signUpState.loading,
                  color: buttonColor,
                  onPressed: () {
                    context
                        .read<SignUpBloc>()
                        .add(StepThreeFormSubmit(context));
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}
