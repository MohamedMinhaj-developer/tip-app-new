import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/auth/sign_up/step_three/step_three.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class Portrait extends StatefulWidget {
  const Portrait({super.key});

  @override
  State<Portrait> createState() => _PortraitState();
}

class _PortraitState extends State<Portrait> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    context.read<SignUpBloc>().add(SetStep3FormKey(_formKey));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        const PageTitle(),
        const SizedBox(height: 30),
        Form(
          key: _formKey,
          child: const Column(
            children: [
              BankNameInput(),
              SizedBox(height: 15),
              AccountNumberInput(),
              SizedBox(height: 15),
              IBANInput(),
              SizedBox(height: 20),
              PrimaryAction(),
              SizedBox(height: 32),
            ],
          ),
        )
      ],
    );
  }
}
