import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class BankNameInput extends StatelessWidget {
  const BankNameInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.bankNameController != current.bankNameController,
      builder: (context, state) {
        return CustomInput(
          controller: state.bankNameController,
          placeholder: AppLocalizations.of(context)!.bankName,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterYourBankName).required().build(),
           prefixIcon: const Icon(
                Icons.account_balance,
                size: 20,
                color: AppColors.grayLight,
              ),
        );
      },
    );
  }
}
