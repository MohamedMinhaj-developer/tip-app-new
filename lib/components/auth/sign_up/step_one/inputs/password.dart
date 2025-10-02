import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:form_validator/form_validator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

import '../../../../../config/themes/colors.dart';

class PasswordInput extends StatefulWidget {
  const PasswordInput({super.key});

  @override
  _PasswordInputState createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool _isPasswordValid = false;

  bool isRequired = false;
  bool eightCharacter = false;
  bool upperCase = false;
  bool lowerCase = false;
  bool atleaseOneNum = false;

  void validatePassword(String value) {
    setState(() {
      isRequired = value.isEmpty;
      eightCharacter = value.length >= 8;
      upperCase = RegExp(r'[A-Z]').hasMatch(value);
      lowerCase = RegExp(r'[a-z]').hasMatch(value);
      atleaseOneNum = RegExp(r'\d').hasMatch(value);

      _isPasswordValid =
          eightCharacter && upperCase && lowerCase && atleaseOneNum;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) =>
          previous.passwordController != current.passwordController ||
          previous.showPassword != current.showPassword,
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomInput(
                controller: state.passwordController,
                onChange: (value) {
                  validatePassword(value);

                  context.read<SignUpBloc>().add(ForceReload());
                  context
                      .read<SignUpBloc>()
                      .add(GetPasswordValidationStatus(_isPasswordValid));

                  setState(() {
                    _isPasswordValid = ValidationBuilder()
                            .regExp(
                                Regex.password,
                                AppLocalizations.of(context)!
                                    .passwordMustContainAtLeastOneUppercaseLetterOneLowercaseLetterOneNumberAndBeAtLeast8CharactersLong)
                            .build()(value) ==
                        null;
                  });
                },
                placeholder: AppLocalizations.of(context)!.typeYourPassword,
                prefixIcon: const Icon(
                  Icons.lock,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    !state.showPassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                  onPressed: () =>
                      context.read<SignUpBloc>().add(ToggleShowPassword()),
                ),
                obscureText: !state.showPassword,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password Required';
                  }
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.containerBorder,
                      width: 2,
                    )),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Password Must Contain :',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blackColor),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    buildRequirementText(
                        'At least one lowercase case letter', lowerCase),
                    buildRequirementText(
                        'At least one upper case letter', upperCase),
                    buildRequirementText('At least one number', atleaseOneNum),
                    buildRequirementText(
                        'Minimum 8 Characters', eightCharacter),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget buildRequirementText(String text, bool isValid) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 5),
    child: Row(
      children: [
        Icon(
          isValid ? Icons.check : Icons.close,
          color: isValid ? Colors.green : Colors.red,
        ),
        const SizedBox(
          width: 5,
        ),
        Flexible(
          child: Text(
            text,
            style: TextStyle(color: isValid ? Colors.green : Colors.red),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}
