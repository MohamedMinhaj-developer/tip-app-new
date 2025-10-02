import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/utils/utils.dart';

class Content extends StatelessWidget {
  const Content({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.ourOrigins,
            style: Theme.of(context).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 20),
          Text(
            AppLocalizations.of(context)!.ourOriginsContent1,
            style: Theme.of(context).textTheme.bodyLargeTeritary,
          ),
          Text(
            AppLocalizations.of(context)!.ourOriginsContent2,
            style: Theme.of(context).textTheme.bodyLargeTeritary,
          ),
          const SizedBox(height: 20),
          Text(
            AppLocalizations.of(context)!.ourMissionAndVision,
            style: Theme.of(context).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 20),
          Text(
            AppLocalizations.of(context)!.ourMissionAndVisionContent,
            style: Theme.of(context).textTheme.bodyLargeTeritary,
          ),
        ],
      ),
    );
  }
}
