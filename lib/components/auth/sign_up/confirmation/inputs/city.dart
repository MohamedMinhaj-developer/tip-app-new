import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class CityInput extends StatelessWidget {
  const CityInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.cityController != current.cityController || previous.editMode != current.editMode,
      builder: (context, state) {
        return CustomInput(
          controller: state.cityController,
          placeholder: AppLocalizations.of(context)!.city,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterYourCity).required().build(),
          readOnly: !state.editMode,
          floatingLabelBehavior: FloatingLabelBehavior.always,
        );
      },
    );
  }
}
