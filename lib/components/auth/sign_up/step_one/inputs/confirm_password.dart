import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';
import 'package:tipapp/validators/extensions.dart';

class ConfirmPasswordInput extends StatelessWidget {
  const ConfirmPasswordInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) =>
          previous.confirmPasswordController !=
              current.confirmPasswordController ||
          previous.passwordController != current.passwordController ||
          previous.showConfirmPassword != current.showConfirmPassword ||
          previous.forceReload != current.forceReload,
      builder: (context, state) {
        return CustomInput(
          controller: state.confirmPasswordController,
          placeholder: AppLocalizations.of(context)!.confirmYourPassword,
          prefixIcon: const Icon(
            Icons.lock,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              !state.showConfirmPassword
                  ? Icons.visibility_off
                  : Icons.visibility,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
            onPressed: () =>
                context.read<SignUpBloc>().add(ToggleShowConfirmPassword()),
          ),
          obscureText: !state.showConfirmPassword,
          validator: ValidationBuilder(
                  requiredMessage:
                      AppLocalizations.of(context)!.pleaseConfirmYourPassword)
              .required()
              .equals(state.passwordController.text,
                  AppLocalizations.of(context)!.passwordsDoNotMatch)
              .build(),
          autovalidateMode: AutovalidateMode.onUserInteraction,
        );
      },
    );
  }
}
