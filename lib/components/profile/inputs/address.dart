import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';

class AddressInput extends StatelessWidget {
  const AddressInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) =>
          previous.addressController != current.addressController ||
          previous.editMode != current.editMode,
      builder: (context, state) {
        return CustomInput(
          controller: state.addressController,
          placeholder: AppLocalizations.of(context)!.address,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          validator: ValidationBuilder(
                  requiredMessage:
                      AppLocalizations.of(context)!.pleaseEnterYourAddress)
              .required()
              .build(),
          readOnly: !state.editMode,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          minLines: 1,
          maxLines: 5,
        );
      },
    );
  }
}
