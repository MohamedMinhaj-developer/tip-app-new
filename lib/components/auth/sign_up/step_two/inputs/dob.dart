import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class DOBInput extends StatelessWidget {
  const DOBInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) =>
          previous.dobController != current.dobController,
      builder: (context, state) {
        return DateInput(
          controller: state.dobController,
          placeholder: AppLocalizations.of(context)!.dob,
          validator: ValidationBuilder(
                  requiredMessage:
                      AppLocalizations.of(context)!.pleaseEnterYourBirthday)
              .required()
              .build(),
          prefixIcon: const Icon(
            FontAwesomeIcons.calendarWeek,
            size: 15,
            color: AppColors.grayLight,
          ),
          disableFutureDates: true,
        );
      },
    );
  }
}
