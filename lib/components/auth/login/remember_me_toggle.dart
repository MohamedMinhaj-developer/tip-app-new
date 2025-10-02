import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/state/auth/login/login_bloc.dart';

class RememberMeToggle extends StatefulWidget {
  const RememberMeToggle({super.key});

  @override
  State<RememberMeToggle> createState() => _RememberMeToggleState();
}

class _RememberMeToggleState extends State<RememberMeToggle> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            return Checkbox(
                value: state.isRememberMe,
                onChanged: (val) {
                  context
                      .read<LoginBloc>()
                      .add(ToggleRememberMeEvent(isRememberMe: val ?? false));
                });
          },
        ),
        const Text('Remember Me')
      ],
    );
  }
}
