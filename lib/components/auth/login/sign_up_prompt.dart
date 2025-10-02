import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/routes/routes.dart';

class SignUpPrompt extends StatelessWidget {
  const SignUpPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              AppLocalizations.of(context)!.dontHaveAnAccountYet,
              style: Theme.of(context).textTheme.bodyLargeQuaternary,
            ),
          ),
        ),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: TextButton(
              onPressed: () => Navigator.pushNamed(context, Routes.signUp),
              style: TextButton.styleFrom(
                overlayColor: Colors.transparent,
              ),
              child: Text(
                AppLocalizations.of(context)!.signUpHere,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                    ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
