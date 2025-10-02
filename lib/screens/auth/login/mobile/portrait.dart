import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:local_auth/local_auth.dart';
import 'package:tipapp/components/auth/login/login.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/login/login_bloc.dart';

class Portrait extends StatefulWidget {
  const Portrait({super.key});

  @override
  State<Portrait> createState() => _PortraitState();
}

class _PortraitState extends State<Portrait> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final LocalAuthentication auth = LocalAuthentication();
  bool _isBiometricAvailable = false;

  @override
  void initState() {
    context.read<LoginBloc>().add(SetFormKey(_formKey));
    _checkBiometricAvailability();
    super.initState();
  }

  Future<void> _checkBiometricAvailability() async {
    bool canAuthenticate = await auth.canCheckBiometrics;
    bool isDeviceSupported = await auth.isDeviceSupported();
    setState(() {
      _isBiometricAvailable = canAuthenticate && isDeviceSupported;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Branding(
          height: 120.0,
          width: 120.0,
        ),
        const SizedBox(height: 20),
        const PageTitle(),
        const SizedBox(height: 30),
        Form(
          key: _formKey,
          child: const Column(
            children: [
              EmailInput(),
              SizedBox(height: 15),
              PasswordInput(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      // child: RememberMeToggle(),
                    ),
                  ),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: ForgotPasswordPrompt(),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),
              PrimaryAction(),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppLocalizations.of(context)!.or,
          style: Theme.of(context).textTheme.bodyMediumSecondary,
        ),
        const SizedBox(height: 8),
        const SocialActions(),
        const SizedBox(height: 4),
        const SignUpPrompt(),
        SizedBox(
          height: (Theme.of(context).platform == TargetPlatform.iOS &&
                  MediaQuery.of(context).size.height < 700)
              ? 30
              : universalPadding,
        ),
      ],
    );
  }
}
