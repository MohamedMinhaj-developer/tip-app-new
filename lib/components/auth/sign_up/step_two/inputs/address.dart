import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class AddressInput extends StatelessWidget {
  const AddressInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.addressController != current.addressController,
      builder: (context, state) {
        return CustomInput(
          controller: state.addressController,
          placeholder: AppLocalizations.of(context)!.address,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterYourAddress)
              .required()
              .build(),
              prefixIcon: const Icon(
            Icons.location_on,
            size: 20,
            color: AppColors.grayLight,
          ),
        );
      },
    );
  }
}
