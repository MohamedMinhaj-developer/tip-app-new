import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/utils/size.dart';

import '../../../config/themes/colors.dart';
import '../../../services/user/model/user_role.dart';
import '../../../state/auth/auth_bloc.dart';

class ReviewAction extends StatelessWidget {
  const ReviewAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AuthBloc, AuthState, UserRole?>(
      selector: (state) => state.activeRole,
      builder: (context, activeRole) {
        final bool isServiceProvider = activeRole == UserRole.SERVICE_PROVIDER;

        final Color containerColor =
            isServiceProvider ? AppColors.systemRedColorForSP : Colors.white;
        final Color textColor = isServiceProvider
            ? AppColors.systemWhite
            : AppColors.systemBlueColorForTipper;
        final Color iconColor = isServiceProvider
            ? AppColors.systemWhite
            : AppColors.systemBlueColorForTipper;

        return GestureDetector(
          onTap: () {
            Navigator.of(context).pushNamed(Routes.reviews);
          },
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 68),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: containerColor,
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
                  SvgPicture.asset(
                    "assets/images/svg/reviews.svg",
                    width: 24 / responsiveScaleFactor,
                    height: 24 / responsiveScaleFactor,
                    colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    AppLocalizations.of(context)!.reviews,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(fontSize: 13, color: textColor),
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
