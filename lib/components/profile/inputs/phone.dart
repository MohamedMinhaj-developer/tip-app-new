import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';
import 'package:tipapp/utils/phone_number.dart';

class PhoneNumberInput extends StatelessWidget {
  const PhoneNumberInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) => previous.phone != current.phone || previous.editMode != current.editMode,
      builder: (context, state) {
        return PhoneInput(
          value: state.phone,
          placeholder: AppLocalizations.of(context)!.phone,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          readOnly: !state.editMode,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          onChange: (PhoneNumber number) {
            context.read<ProfileBloc>().add(SetPhoneNumber(number.emptiableValue()));
          },
        );
      },
    );
  }
}
