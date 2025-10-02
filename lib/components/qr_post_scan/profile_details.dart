import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TipBloc, TipState>(
        buildWhen: (previous, current) => previous.scannedUser.data != current.scannedUser.data,
        builder: (context, state) {
          final data = [
            {
              "title": AppLocalizations.of(context)!.age,
              "value": state.scannedUser.data?.age().toString(),
            },
            {
              "title": AppLocalizations.of(context)!.tipAppID,
              "value": state.scannedUser.data?.id.toString(),
            },
          ];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GridView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: universalPadding,
                      mainAxisSpacing: universalPadding,
                      childAspectRatio: 3,
                    ),
                    children: data
                        .map((e) => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e["title"]!,
                                  style: Theme.of(context).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w500),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  e["value"] ?? AppLocalizations.of(context)!.notSpecifiedYet,
                                  style: Theme.of(context).textTheme.titleSmallTeritary.copyWith(fontWeight: FontWeight.w400),
                                )
                              ],
                            ))
                        .toList()),
                const SizedBox(height: universalPadding),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.aboutMe,
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.scannedUser.data != null && state.scannedUser.data!.bio.isNotEmpty ? state.scannedUser.data!.bio : AppLocalizations.of(context)!.notSpecifiedYet,
                      style: Theme.of(context).textTheme.titleSmallTeritary.copyWith(fontWeight: FontWeight.w400),
                    )
                  ],
                )
              ],
            ),
          );
        });
  }
}
