import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class FirstNameInput extends StatelessWidget {
  const FirstNameInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.firstNameController != current.firstNameController || previous.editMode != current.editMode,
      builder: (context, state) {
        return CustomInput(
          controller: state.firstNameController,
          placeholder: AppLocalizations.of(context)!.firstName,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterYourFirstName).required().build(),
          readOnly: !state.editMode,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          textCapitalization: TextCapitalization.words,
          keyboardType: TextInputType.name,
          inputFormatters: [
            alphabeticalFormatter(),
          ],
        );
      },
    );
  }
}
