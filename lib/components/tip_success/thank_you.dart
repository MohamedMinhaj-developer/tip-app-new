import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/utils/utils.dart';

class ThankYou extends StatelessWidget {
  const ThankYou({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: Column(
        children: [
          Image.asset(
            'assets/images/correct.png',
            width: screenWidth * 0.5,
          ),
          const SizedBox(height: 10),
          Text(
            AppLocalizations.of(context)!.thankYou,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 10),
          Text(
            AppLocalizations.of(context)!.thankYouForUsingTippingApp,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w400),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
