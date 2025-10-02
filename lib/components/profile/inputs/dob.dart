import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';

class DOBInput extends StatelessWidget {
  const DOBInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) =>
          previous.dobController != current.dobController ||
          previous.editMode != current.editMode,
      builder: (context, state) {
        return DateInput(
          controller: state.dobController,
          placeholder: AppLocalizations.of(context)!.dob,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          validator: ValidationBuilder(
                  requiredMessage:
                      AppLocalizations.of(context)!.pleaseEnterYourBirthday)
              .required()
              .build(),
          readOnly: !state.editMode,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          disableFutureDates: true,
        );
      },
    );
  }
}
