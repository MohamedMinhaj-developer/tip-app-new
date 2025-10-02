import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/routes/routes.dart';

class ForgotPasswordPrompt extends StatelessWidget {
  const ForgotPasswordPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
      
        onPressed: () =>
            Navigator.pushNamed(context, Routes.passwordResetInitiate),
        style: TextButton.styleFrom(
          overlayColor: Colors.transparent,
        ),
        child: Text(AppLocalizations.of(context)!.forgotPasswordQ,
            style: Theme.of(context).textTheme.bodyMediumSecondary),
      ),
    );
  }
}
