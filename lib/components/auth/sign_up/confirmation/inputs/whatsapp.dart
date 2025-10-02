import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';
import 'package:tipapp/utils/phone_number.dart';

class WhatsappInput extends StatelessWidget {
  const WhatsappInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.whatsapp != current.whatsapp || previous.editMode != current.editMode,
      builder: (context, state) {
        return PhoneInput(
          value: state.whatsapp,
          placeholder: AppLocalizations.of(context)!.whatsapp,
          hint: AppLocalizations.of(context)!.notSpecifiedYet,
          readOnly: !state.editMode,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          onChange: (PhoneNumber number){
            context.read<SignUpBloc>().add(SetWhatsappNumber(number.emptiableValue()));
          },
          ignoreBlank: true,
        );
      },
    );
  }
}
