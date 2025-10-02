import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/tip/tip_bloc.dart' as tip;

import '../../config/themes/colors.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    final activeRole = context.read<AuthBloc>().state.activeRole;

    if (activeRole != UserRole.SERVICE_PROVIDER) {
      return const SizedBox();
    }

    return Padding(
      padding: const EdgeInsets.all(universalPadding),
      child: RoundedTextButton(
        AppLocalizations.of(context)!.tipBalance,
        onPressed: () {
          context.read<tip.TipBloc>().add(tip.Reset());
          Navigator.of(context).pushNamed(Routes.balance);
        },
        color: AppColors.systemRedColorForSP,
        textColor: AppColors.systemWhite,
      ),
    );
  }
}
