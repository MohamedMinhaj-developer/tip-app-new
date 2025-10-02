import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

class EmailInput extends StatelessWidget {
  const EmailInput({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomInput(
      value: context.read<AuthBloc>().state.currentUser!.email,
      placeholder: AppLocalizations.of(context)!.email,
      hint: AppLocalizations.of(context)!.notSpecifiedYet,
      readOnly: true,
      floatingLabelBehavior: FloatingLabelBehavior.always,
    );
  }
}
