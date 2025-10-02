import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class LastNameInput extends StatelessWidget {
  const LastNameInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.lastNameController != current.lastNameController || previous.editMode != current.editMode,
      builder: (context, state) {
        return CustomInput(
          controller: state.lastNameController,
          placeholder: AppLocalizations.of(context)!.lastName,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterYourLastName).required().build(),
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
