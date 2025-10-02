import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class PageTitle extends StatelessWidget {
  const PageTitle({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) => previous.editMode != current.editMode,
      builder: (context, state) {
        if (!state.editMode) return const SizedBox();
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: Column(
            children: [
              Text(
                AppLocalizations.of(context)!.editProfile,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );
      },
    );
  }
}
