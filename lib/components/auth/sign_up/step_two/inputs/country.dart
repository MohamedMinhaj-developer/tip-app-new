import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/colors.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class CountryInput extends StatelessWidget {
  const CountryInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.countryController != current.countryController,
      builder: (context, state) {
        return CustomInput(
          controller: state.countryController,
          placeholder: AppLocalizations.of(context)!.country,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterYourCountry).required().build(),
          prefixIcon: const Icon(
            FontAwesomeIcons.earthAmericas,
            size: 15,
            color: AppColors.grayLight,
          ),
        );
      },
    );
  }
}
