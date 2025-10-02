import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/buttons/buttons.dart';
import 'package:tipapp/components/common/core/buttons/rounded_text_button/variants.dart';
import 'package:tipapp/components/common/core/question_dialog.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

import '../../../config/themes/colors.dart';
import '../../../services/core/cache.service.dart';
import '../../../utils/mappers.dart';

class RoleSwitchContent extends StatelessWidget {
  const RoleSwitchContent({
    super.key,
  });

  void onRoleSelected(BuildContext context, UserRole role) {
    final authBloc = context.read<AuthBloc>();
    Navigator.of(context).pop();
    if (authBloc.state.activeRole != role) {
      showQuestionDialog(
        context,
        imagePathOverride:
            authBloc.state.currentUser!.role == UserRole.SERVICE_PROVIDER
                ? 'assets/images/svg/popup.svg'
                : 'assets/images/svg/popup_sp.svg',
        question: authBloc.state.currentUser!.role != UserRole.BOTH
            ? AppLocalizations.of(context)!
                .doYouReallyWantToSignInAsA(role.localizedValue())
            : AppLocalizations.of(context)!
                .doYouReallyWantToSwitchTo(role.localizedValue()),
        onYes: (BuildContext dialogContext) async {
          if (authBloc.state.currentUser!.role != UserRole.BOTH) {
            await UserService.updateCurrentUserRole(UserRole.BOTH)
                .then((user) async {
              if (user != null) {
                await CacheService.setUserRole(
                    Mappers.userRoleToString(user.role));

                authBloc.add(SetCurrentUser(user));
              }
            });
          }
          authBloc.add(SetActiveRole(role));
          if (dialogContext.mounted) Navigator.of(dialogContext).pop();
        },
        onNo: (BuildContext dialogContext) {
          if (dialogContext.mounted) Navigator.of(dialogContext).pop();
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: Container(
            padding: const EdgeInsets.all(universalPadding),
            color: Colors.white,
            child: Wrap(
              runSpacing: 20,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    AppLocalizations.of(context)!.switchAccounts,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall!
                        .copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                ...(state.activeRole == UserRole.SERVICE_PROVIDER
                    ? [
                        RoundedTextButton(
                          AppLocalizations.of(context)!.serviceProvider,
                          onPressed: () => onRoleSelected(
                              context, UserRole.SERVICE_PROVIDER),
                          suffixIcon: Icons.check_circle,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          horizontalPadding: 24.0, // Add horizontal padding
                          textColor: AppColors.systemWhite,
                          color: AppColors.systemRedColorForSP,
                        ),
                        RoundedTextButton(
                          state.currentUser!.role != UserRole.BOTH
                              ? AppLocalizations.of(context)!.signInAsATipper
                              : AppLocalizations.of(context)!.tipper,
                          onPressed: () =>
                              onRoleSelected(context, UserRole.TIPPER),
                          type: ButtonType.secondary,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          horizontalPadding: 24.0, // Add horizontal padding
                          textColor: AppColors.systemRedColorForSP,
                          outlineColor: AppColors.systemRedColorForSP,
                        ),
                      ]
                    : [
                        RoundedTextButton(
                          AppLocalizations.of(context)!.tipper,
                          onPressed: () =>
                              onRoleSelected(context, UserRole.TIPPER),
                          suffixIcon: Icons.check_circle,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          horizontalPadding: 24.0, // Add horizontal padding
                          textColor: AppColors.systemWhite,
                          color: AppColors.systemBlueColorForTipper,
                        ),
                        RoundedTextButton(
                          state.currentUser!.role != UserRole.BOTH
                              ? AppLocalizations.of(context)!
                                  .signInAsAServiceProvider
                              : AppLocalizations.of(context)!.serviceProvider,
                          onPressed: () => onRoleSelected(
                              context, UserRole.SERVICE_PROVIDER),
                          type: ButtonType.secondary,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          horizontalPadding: 24.0, // Add horizontal padding
                          textColor: AppColors.systemBlueColorForTipper,
                          outlineColor: AppColors.systemBlueColorForTipper,
                        ),
                      ]),
                Container(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }
}
