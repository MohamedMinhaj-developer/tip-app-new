import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

class Rating extends StatelessWidget {
  const Rating({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TipBloc, TipState>(
      buildWhen: (previous, current) => previous.rating != current.rating,
      builder: (context, state) {
        return Column(
          children: [
            Text(
              AppLocalizations.of(context)!.rateMyService,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            RatingStars(
              value: state.rating,
              onValueChanged: (r) => context.read<TipBloc>().add(SetRating(r)),
              starCount: 5,
              starSize: 35,
              starSpacing: 20,
              valueLabelVisibility: false,
              animationDuration: const Duration(milliseconds: 1000),
              starOffColor: AppColors.grayLight.withOpacity(0.25),
              starColor: Colors.amber,
            )
          ],
        );
      },
    );
  }
}
