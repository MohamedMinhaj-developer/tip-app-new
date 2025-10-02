import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class LastNameInput extends StatefulWidget {
  const LastNameInput({super.key});

  @override
  State<LastNameInput> createState() => _LastNameInputState();
}

class _LastNameInputState extends State<LastNameInput> {
  @override
  void initState() {
    final currentUser = context.read<AuthBloc>().state.currentUser;
    if (currentUser != null && currentUser.lastName.isNotEmpty) {
      context.read<SignUpBloc>().state.lastNameController.text = currentUser.lastName;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.lastNameController != current.lastNameController,
      builder: (context, state) {
        return CustomInput(
          controller: state.lastNameController,
          placeholder: AppLocalizations.of(context)!.lastName,
          validator: ValidationBuilder(requiredMessage: AppLocalizations.of(context)!.pleaseEnterYourLastName).required().build(),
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
