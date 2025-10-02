import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/rating/rating_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class Summary extends StatelessWidget {
  const Summary({super.key});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(28.0);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: universalPadding),
      child: BlocBuilder<RatingBloc, RatingState>(
          buildWhen: (previous, current) => previous.summary != current.summary,
          builder: (context, state) {
            if (state.summary.loading) {
              return Skeleton(
                radius: radius,
                height: 48.0,
                width: screenWidth,
              );
            }
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: radius,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RatingStars(
                    value: state.summary.data!.overallRating,
                    starSize: 28,
                    starSpacing: 8,
                    valueLabelVisibility: false,
                    starOffColor: AppColors.grayLight.withOpacity(0.25),
                    starColor: Colors.amber,
                  ),
                  const SizedBox(width: 10.0),
                  Text(
                    AppLocalizations.of(context)!.outOfNumber(5, state.summary.data!.overallRating),
                    style: const TextStyle(fontSize: 15.0),
                  ),
                ],
              ),
            );
          }),
    );
  }
}
