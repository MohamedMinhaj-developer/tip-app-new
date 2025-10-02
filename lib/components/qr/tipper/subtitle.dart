import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/utils/utils.dart';

class Subtitle extends StatelessWidget {
  const Subtitle({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: Column(
        children: [
          Text(
            AppLocalizations.of(context)!.foundOnYourParcel,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                fontWeight: FontWeight.w100,
                color: AppColors.systemBlueColorForTipper),
          ),
        ],
      ),
    );
  }
}
