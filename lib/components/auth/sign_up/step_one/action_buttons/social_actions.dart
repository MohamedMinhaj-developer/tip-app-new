import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class SocialActions extends StatelessWidget {
  const SocialActions({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.loading != current.loading || previous.attemptedType != current.attemptedType,
      builder: (context, state) {
        final b = context.read<SignUpBloc>();
        return Column(
          children: [
            AppleButton(
              loading: state.loading && state.attemptedType == AuthType.APPLE,
              disabled: state.loading,
              signIn: false,
              onPressed: () {
                b.add(StepOneFormSubmit(context, AuthType.APPLE));
              },
            ),
            const SizedBox(height: 8),
            GoogleButton(
              loading: state.loading && state.attemptedType == AuthType.GOOGLE,
              disabled: state.loading,
              signIn: false,
              onPressed: () {
                b.add(StepOneFormSubmit(context, AuthType.GOOGLE));
              },
            ),
            const SizedBox(height: 8),
            FacebookButton(
              loading: state.loading && state.attemptedType == AuthType.FACEBOOK,
              disabled: state.loading,
              signIn: false,
              onPressed: () {
                b.add(StepOneFormSubmit(context, AuthType.FACEBOOK));
              },
            ),
          ],
        );
      },
    );
  }
}
