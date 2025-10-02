import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/auth/sign_up/step_two/step_two.dart';
import 'package:tipapp/constants/constants.dart';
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
    context.read<SignUpBloc>().add(SetStep2FormKey(_formKey));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        const PageTitle(),
        const SizedBox(height: 30),
        Form(
          key: _formKey,
          child: const Column(
            children: [
              ProfileImageInput(),
              SizedBox(height: 15),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: FirstNameInput()),
                  SizedBox(width: universalPadding),
                  Expanded(child: LastNameInput()),
                ],
              ),
              SizedBox(height: 15),
              AddressInput(),
              SizedBox(height: 15),
              DOBInput(),
              SizedBox(height: 15),
              PhoneNumberInput(),
              SizedBox(height: 15),
              WhatsappInput(),
              SizedBox(height: 15),
              SameNumberSelector(),
              SizedBox(height: 15),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: CountryInput()),
                  SizedBox(width: universalPadding),
                  Expanded(child: CityInput()),
                ],
              ),
              SizedBox(height: 15),
              BioInput(),
              SizedBox(height: 15),
              PrimaryAction(),
              SizedBox(height: universalPadding),
            ],
          ),
        ),
      ],
    );
  }
}
