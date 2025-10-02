import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/regex.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class IBANInput extends StatelessWidget {
  const IBANInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.ibanController != current.ibanController || previous.editMode != current.editMode,
      builder: (context, state) {
        return CustomInput(
          controller: state.ibanController,
          placeholder: AppLocalizations.of(context)!.ibanNumber,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterAValidIbanNumber)
              .regExp(Regex.iban, AppLocalizations.of(context)!.pleaseEnterAValidIbanNumber)
              .required()
              .build(),
          readOnly: !state.editMode,
          floatingLabelBehavior: FloatingLabelBehavior.always,
        );
      },
    );
  }
}
