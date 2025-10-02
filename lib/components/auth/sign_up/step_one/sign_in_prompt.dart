import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';

class SignInPrompt extends StatelessWidget {
  const SignInPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            AppLocalizations.of(context)!.alreadyHaveAnAccount,
            style: Theme.of(context).textTheme.bodyLargeQuaternary,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        TextButton(
          onPressed: Navigator.of(context).pop,
          style: TextButton.styleFrom(
            overlayColor: Colors.transparent,
          ),
          child: Text(
            AppLocalizations.of(context)!.signInHere,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontWeight: FontWeight.w400,
                  decoration: TextDecoration.underline,
                ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
