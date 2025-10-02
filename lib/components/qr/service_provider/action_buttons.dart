import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/routes/routes.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RoundedTextButton(
          AppLocalizations.of(context)!.reviews,
          onPressed: () => Navigator.of(context).pushNamed(Routes.reviews),
        ),
        const SizedBox(height: 8),
        RoundedTextButton(
          AppLocalizations.of(context)!.tipBalance,
          onPressed: () => Navigator.of(context).pushNamed(Routes.balance),
        ),
      ],
    );
  }
}
