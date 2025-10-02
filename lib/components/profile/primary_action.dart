// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:tipapp/components/common/core/core.dart';
// import 'package:tipapp/state/profile/profile_bloc.dart';

// class PrimaryAction extends StatelessWidget {
//   const PrimaryAction({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ProfileBloc, ProfileState>(
//       buildWhen: (previous, current) => previous.loading != current.loading || previous.editMode != current.editMode,
//       builder: (context, state) {
//         final profileBloc = context.read<ProfileBloc>();
//         if (!state.editMode) return const SizedBox();
//         return Column(
//           children: [
//             RoundedTextButton(
//               AppLocalizations.of(context)!.update,
//               loading: state.loading,
//               disabled: state.loading,
//               suffixIcon: !state.editMode ? Icons.logout : null,
//               onPressed: () {
//                 profileBloc.add(FormSubmit(context));
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/services/user/model/user_role.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';

import '../../config/themes/colors.dart'; // Import AuthBloc to get activeRole

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) =>
          previous.loading != current.loading ||
          previous.editMode != current.editMode,
      builder: (context, state) {
        final profileBloc = context.read<ProfileBloc>();

        // Get the active user role
        final activeRole =
            context.select((AuthBloc bloc) => bloc.state.activeRole);

        // Check if the role is SERVICE_PROVIDER to update button colors
        final isServiceProvider = activeRole == UserRole.SERVICE_PROVIDER;

        // Define text and background colors based on the role
        final textColor = isServiceProvider ? AppColors.systemWhite : null;
        final buttonColor = isServiceProvider
            ? AppColors.systemRedColorForSP
            : AppColors.systemBlueColorForTipper;

        if (!state.editMode) return const SizedBox();

        return Column(
          children: [
            RoundedTextButton(
              AppLocalizations.of(context)!.update,
              loading: state.loading,
              disabled: state.loading,
              suffixIcon: !state.editMode ? Icons.logout : null,
              onPressed: () {
                profileBloc.add(FormSubmit(context));
              },
              // Pass the colors as parameters to the RoundedTextButton
              textColor: textColor,
              color: buttonColor,
            ),
          ],
        );
      },
    );
  }
}
