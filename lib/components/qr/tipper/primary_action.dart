import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/colors.dart';
import 'package:tipapp/constants/constants.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return RoundedTextButton(
      AppLocalizations.of(context)!.backToHome,
      onPressed: () {
        Navigator.of(context).pop();
      },
      padding: const EdgeInsets.symmetric(
          horizontal: universalPadding, vertical: 28),
      textStyle: Theme.of(context).textTheme.headlineMedium!.copyWith(
            fontWeight: FontWeight.w500,
          ),
      color: AppColors.systemBlueColorForTipper,
    );
  }
}
