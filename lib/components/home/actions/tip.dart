import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/user/model/user_role.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/size.dart';

import '../../../config/themes/colors.dart'; // Assuming AppColors is defined here

class TipAction extends StatelessWidget {
  const TipAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) =>
          previous.activeRole != current.activeRole,
      builder: (context, state) {
        final isServiceProvider = state.activeRole == UserRole.SERVICE_PROVIDER;

        return GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(
              isServiceProvider ? Routes.balance : Routes.history,
            );
          },
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 68),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isServiceProvider
                    ? AppColors.systemRedColorForSP
                    : AppColors.systemWhite,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.25),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isServiceProvider ? Icons.account_balance : Icons.history,
                    size: (isServiceProvider ? 32 : 36) / responsiveScaleFactor,
                    color: isServiceProvider
                        ? AppColors.systemWhite
                        : AppColors.systemBlueColorForTipper,
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(
                      isServiceProvider
                          ? AppLocalizations.of(context)!.tipBalance
                          : AppLocalizations.of(context)!.tipHistory,
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontSize: 13,
                            color: isServiceProvider
                                ? AppColors.systemWhite
                                : AppColors.systemBlueColorForTipper,
                            overflow: TextOverflow.ellipsis,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
