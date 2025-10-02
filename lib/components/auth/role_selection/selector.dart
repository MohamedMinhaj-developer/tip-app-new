import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/buttons/rounded_text_button/variants.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

class Selector extends StatelessWidget {
  const Selector({super.key});

  void selectRole(BuildContext context, UserRole role) {
    final b = context.read<AuthBloc>();
    b.add(SetActiveRole(role));
    if (b.state.currentUser?.role == UserRole.BOTH ||
        b.state.currentUser?.role == UserRole.TIPPER ||
        b.state.currentUser?.role == UserRole.SERVICE_PROVIDER) {
      Navigator.pushNamedAndRemoveUntil(context, Routes.home, (route) => false);
    } else {
      Navigator.pushNamed(context, Routes.signUpStep2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          AppLocalizations.of(context)!.iamThe,
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 50),
        Row(
          children: [
            Text(
              AppLocalizations.of(context)!.pleaseSelect,
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge!
                  .copyWith(fontWeight: FontWeight.w400),
              textAlign: TextAlign.left,
            ),
          ],
        ),
        const SizedBox(height: 15),
        RoundedTextButton(
          AppLocalizations.of(context)!.serviceProvider,
          onPressed: () => selectRole(context, UserRole.SERVICE_PROVIDER),
        ),
        const SizedBox(height: 15),
        RoundedTextButton(
          AppLocalizations.of(context)!.tipper,
          type: ButtonType.secondary,
          onPressed: () => selectRole(context, UserRole.TIPPER),
        ),
      ],
    );
  }
}

// Widget selectRolePage(String userRole, BuildContext context) {
//   if (userRole == 'UserRole.BOTH') {
//     return RoleSelection(isSignUpFlow: false);
//     ;
//   } else if (userRole == 'UserRole.TIPPER') {
//     return Home();
//   } else if (userRole == 'UserRole.SERVICE_PROVIDER') {
//     return Home();
//   } else {
//     return Login();
//   }
// }
