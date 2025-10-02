import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return RoundedTextButton(
      AppLocalizations.of(context)!.backToHome,
      onPressed: () => Navigator.of(context).pop(),
      textStyle: Theme.of(context).textTheme.headlineMedium,
    );
  }
}
