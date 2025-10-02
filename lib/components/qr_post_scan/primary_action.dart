import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/routes/routes.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return RoundedTextButton(
      AppLocalizations.of(context)!.tipAndServiceReview,
      onPressed: () => Navigator.of(context).pushNamed(Routes.tipAndReview),
      textStyle: Theme.of(context).textTheme.headlineMedium,
      color: AppColors.systemBlueColorForTipper,
    );
  }
}
