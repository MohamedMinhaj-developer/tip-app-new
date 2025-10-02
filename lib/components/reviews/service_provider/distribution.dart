import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/rating/rating_bloc.dart';

class Distribution extends StatelessWidget {
  const Distribution({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RatingBloc, RatingState>(
        buildWhen: (previous, current) => previous.summary != current.summary,
        builder: (context, state) {
          if (state.summary.loading) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return Column(
            children: [
              Text(
                AppLocalizations.of(context)!.customerRatings(state.summary.data!.totalRatings),
                style: const TextStyle(fontSize: 12.0),
              ),
              const SizedBox(height: universalPadding),
              ...state.summary.data!.ratingDistributions.map(
                (distribution) => Padding(
                  padding: const EdgeInsets.only(bottom: 18.0),
                  child: Row(
                    children: [
                      Text(
                        AppLocalizations.of(context)!.stars(distribution.rating),
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(width: 5.0),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(13.0), // Add border radius here
                          child: LinearProgressIndicator(
                            value: distribution.percentage / 100,
                            color: Colors.amber,
                            backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                            minHeight: 8.0, // Height of the progress bar
                          ),
                        ),
                      ),
                      const SizedBox(width: 15.0),
                      Text(
                        '${distribution.percentage.toStringAsFixed(0)}%',
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        });
  }
}
