import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/password_reset/password_reset_bloc.dart';

class EmailInput extends StatelessWidget {
  const EmailInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PasswordResetBloc, PasswordResetState>(
      buildWhen: (previous, current) => previous.emailController != current.emailController,
      builder: (context, state) {
        return CustomInput(
          controller: state.emailController,
          placeholder: AppLocalizations.of(context)!.enterYourEmailAddress,
          keyboardType: TextInputType.emailAddress,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterYourEmailAddress)
              .required()
              .email(AppLocalizations.of(context)!.pleaseEnterAValidEmailAddress)
              .build(),
        );
      },
    );
  }
}
