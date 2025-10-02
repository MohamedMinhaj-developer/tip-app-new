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
          buildWhen: (previous, current) =>
              previous.loading != current.loading ||
              previous.editMode != current.editMode,
          builder: (context, signUpState) {
            final signUpBloc = context.read<SignUpBloc>();

            return Column(
              children: [
                RoundedTextButton(
                  signUpState.editMode
                      ? AppLocalizations.of(context)!.confirm
                      : AppLocalizations.of(context)!.save,
                  loading: signUpState.loading,
                  disabled: signUpState.loading,
                  color: buttonColor,
                  onPressed: () {
                    if (signUpState.editMode) {
                      if (signUpState.confirmationFormKey!.currentState!
                          .validate()) {
                        signUpBloc.add(ToggleEditMode());
                      }
                    } else {
                      signUpBloc.add(CompleteSignUp(context));
                    }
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
