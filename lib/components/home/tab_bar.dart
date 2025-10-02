import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tipapp/components/common/core/circle_tab_indicator.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/notification/notification_bloc.dart';

import '../../services/user/model/user_role.dart';

class CustomTabBar extends StatelessWidget {
  final int currentTabIndex;
  final UserRole? activeRole;
  final List<int> disabled = const [];

  const CustomTabBar({
    super.key,
    required this.currentTabIndex,
    this.activeRole,
  });

  Color getTabColor(int index) {
    if (disabled.contains(index)) {
      return AppColors.grayMedium;
    }
    if (currentTabIndex == index) {
      return activeRole == UserRole.TIPPER
          ? (currentTabIndex == 0
              ? AppColors.systemWhite
              : AppColors.systemBlueColorForTipper)
          : AppColors.systemRedColorForSP;
    }
    return AppColors.grayMedium;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: activeRole == UserRole.SERVICE_PROVIDER
              ? const Border(
                  top: BorderSide(
                    color: AppColors.grayLight,
                    width: 0.5,
                  ),
                )
              : (currentTabIndex != 0)
                  ? Border(
                      top: BorderSide(
                        color: AppColors.grayLight,
                        width: 0.5,
                      ),
                    )
                  : null),
      child: TabBar(
        unselectedLabelColor: AppColors.grayMedium,
        labelColor: activeRole == UserRole.TIPPER
            ? (currentTabIndex == 0
                ? AppColors.systemWhite
                : AppColors.systemBlueColorForTipper)
            : AppColors.systemRedColorForSP,
        labelPadding: const EdgeInsets.all(0),
        indicatorPadding: const EdgeInsets.all(0),
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: CircleTabIndicator(
          color: activeRole == UserRole.TIPPER
              ? (currentTabIndex == 0
                  ? AppColors.systemWhite
                  : AppColors.systemBlueColorForTipper)
              : AppColors.systemRedColorForSP,
          radius: 3,
        ),
        splashBorderRadius: BorderRadius.zero,
        dividerColor: Colors.transparent,
        onTap: (index) {
          if (index == 4) {
            showQuestionDialog(
              context,
              question: AppLocalizations.of(context)!.doYouReallyWantToSignOut,
              onYes: (context) {
                context.read<AuthBloc>().add(Logout(context));
                Navigator.of(context).pop();
              },
              onNo: (context) => Navigator.of(context).pop(),
            );
            DefaultTabController.of(context)
                .animateTo(DefaultTabController.of(context).previousIndex);
          } else {
            DefaultTabController.of(context).animateTo(index);
          }
        },
        tabs: [
          Tab(
            icon: SvgPicture.asset(
              "assets/images/svg/home.svg",
              width: 28,
              height: 28,
              colorFilter: ColorFilter.mode(getTabColor(0), BlendMode.srcIn),
            ),
          ),
          BlocBuilder<NotificationBloc, NotificationState>(
            buildWhen: (previous, current) =>
                previous.forceReload != current.forceReload,
            builder: (context, state) {
              return Tab(
                icon: Stack(
                  children: [
                    SvgPicture.asset(
                      "assets/images/svg/notification.svg",
                      width: 28,
                      height: 28,
                      colorFilter:
                          ColorFilter.mode(getTabColor(1), BlendMode.srcIn),
                    ),
                    if (state.hasUnreadNotifications())
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
          Tab(
            icon: SvgPicture.asset(
              "assets/images/svg/help.svg",
              width: 30,
              height: 30,
              colorFilter: ColorFilter.mode(getTabColor(2), BlendMode.srcIn),
            ),
          ),
          Tab(
            icon: Transform.translate(
              offset: const Offset(0, -2),
              child: SvgPicture.asset(
                "assets/images/svg/person.svg",
                width: 28,
                height: 28,
                colorFilter: ColorFilter.mode(getTabColor(3), BlendMode.srcIn),
              ),
            ),
          ),
          Tab(
            icon: Transform.translate(
              offset: const Offset(0, -3),
              child: SvgPicture.asset(
                "assets/images/svg/logout.svg",
                width: 28,
                height: 28,
                colorFilter: ColorFilter.mode(getTabColor(4), BlendMode.srcIn),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
