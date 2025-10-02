import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/home/role_switch_sheet/role_switch_sheet.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';

actionsForCurrentTab(int index) {
  switch (index) {
    case 3:
      return [
        BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state.editMode) {
              return const SizedBox();
            }
            return GestureDetector(
              onTap: () => context.read<ProfileBloc>().add(const ToggleEditMode()),
              child: Text(
                AppLocalizations.of(context)!.edit,
                style: Theme.of(context).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w500),
              ),
            );
          },
        )
      ];
    default:
      return const [
        IconButton(
          icon: Icon(Icons.repeat_on_rounded, size: 30.0, color: Colors.black),
          onPressed: openRoleSwitchSheet,
        )
      ];
  }
}
