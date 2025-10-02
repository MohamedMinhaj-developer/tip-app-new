import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class FirstNameInput extends StatefulWidget {
  const FirstNameInput({super.key});

  @override
  State<FirstNameInput> createState() => _FirstNameInputState();
}

class _FirstNameInputState extends State<FirstNameInput> {
  @override
  void initState() {
    final currentUser = context.read<AuthBloc>().state.currentUser;
    if (currentUser != null && currentUser.firstName.isNotEmpty) {
      context.read<SignUpBloc>().state.firstNameController.text = currentUser.firstName;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.firstNameController != current.firstNameController,
      builder: (context, state) {
        return CustomInput(
          controller: state.firstNameController,
          placeholder: AppLocalizations.of(context)!.firstName,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterYourFirstName).required().build(),
          textCapitalization: TextCapitalization.words,
          keyboardType: TextInputType.name,
          inputFormatters: [
            alphabeticalFormatter(),
          ],
        );
      },
    );
  }
}
