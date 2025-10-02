import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/auth/password_reset/password_reset_complete/password_reset_complete.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/password_reset/password_reset_bloc.dart';

class Portrait extends StatefulWidget {
  const Portrait({super.key});

  @override
  State<Portrait> createState() => _PortraitState();
}

class _PortraitState extends State<Portrait> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    context.read<PasswordResetBloc>().add(SetCompletionFormKey(_formKey));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Branding(
          width: 120.0,
          height: 120.0,
        ),
        const SizedBox(height: 20),
        const PageTitle(),
        const SizedBox(height: 30),
        Form(
          key: _formKey,
          child: const Column(
            children: [
              PasswordInput(),
              SizedBox(height: 15),
              ConfirmPasswordInput(),
              SizedBox(height: 25),
              PrimaryAction(),
              SizedBox(height: universalPadding),
            ],
          ),
        ),
      ],
    );
  }
}
