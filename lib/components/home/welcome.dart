import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/components/home/role_switch_sheet/content.dart';
import 'package:tipapp/config/themes/colors.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/global/global_bloc.dart';

import '../../services/user/model/user_role.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  int get tabIndex => 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<GlobalBloc, GlobalState>(
          buildWhen: (previous, current) => previous.version != current.version,
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.only(top: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 40, top: 14),
                      child: BlocBuilder<AuthBloc, AuthState>(
                        buildWhen: (previous, current) =>
                            previous.activeRole != current.activeRole,
                        builder: (context, authState) {
                          final double brandingSize =
                              authState.activeRole == UserRole.TIPPER
                                  ? 100.0
                                  : 120.0;

                          return Branding(
                            width: brandingSize,
                            height: brandingSize,
                            showText: false,
                          );
                        },
                      ),
                    ),
                  ),
                  BlocBuilder<AuthBloc, AuthState>(
                    buildWhen: (previous, current) =>
                        previous.activeRole != current.activeRole,
                    builder: (context, authState) {
                      final containerColor =
                          authState.activeRole == UserRole.SERVICE_PROVIDER
                              ? AppColors.systemBrownsecond
                              : authState.activeRole == UserRole.TIPPER
                                  ? AppColors.systemBlueColorForTipper
                                  : Colors.grey;

                      return Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(24),
                                ),
                              ),
                              builder: (context) {
                                return const RoleSwitchContent();
                              },
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: containerColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            padding: const EdgeInsets.all(8),
                            child: SvgPicture.asset(
                              'assets/images/svg/switch.svg',
                              height: 18,
                              width: 18,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
        BlocBuilder<AuthBloc, AuthState>(
          buildWhen: (previous, current) =>
              previous.activeRole != current.activeRole,
          builder: (context, state) {
            final welcomeTextColor =
                state.activeRole == UserRole.SERVICE_PROVIDER
                    ? AppColors.systemWhite
                    : state.activeRole == UserRole.TIPPER
                        ? AppColors.primary
                        : Colors.grey;

            final roleTextColor = welcomeTextColor;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppLocalizations.of(context)!.welcome,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                        color: welcomeTextColor,
                        fontSize: 30,
                      ),
                ),
                Text(
                  state.activeRole == UserRole.TIPPER
                      ? "Please Tip Generously !"
                      : "${state.activeRole?.localizedValue() ?? ""} !",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                        color: roleTextColor,
                        fontSize: 16,
                      ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
