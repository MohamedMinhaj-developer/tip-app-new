import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class BioInput extends StatelessWidget {
  const BioInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) =>
          previous.bioController != current.bioController ||
          previous.editMode != current.editMode,
      builder: (context, state) {
        return CustomInput(
          controller: state.bioController,
          placeholder: AppLocalizations.of(context)!.bio,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          readOnly: !state.editMode,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          maxLength: 300,
          minLines: 1,
          maxLines: 7,
        );
      },
    );
  }
}
