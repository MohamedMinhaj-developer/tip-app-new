import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/utils/utils.dart';

class PageTitle extends StatelessWidget {
  const PageTitle({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: Column(
        children: [
          Text(
            AppLocalizations.of(context)!.forgotPassword,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            AppLocalizations.of(context)!.pleaseEnterYourEmailToReceiveOTP,
            style: Theme.of(context).textTheme.bodyLargeTeritary.copyWith(fontWeight: FontWeight.w400),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
