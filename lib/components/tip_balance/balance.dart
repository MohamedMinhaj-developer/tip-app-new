import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class Balance extends StatelessWidget {
  const Balance({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
      child: Column(
        children: [
          Text(
            AppLocalizations.of(context)!.amount,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w300),
          ),
          SizedBox(height: screenHeight * 0.01),
          BlocBuilder<AuthBloc, AuthState>(
              buildWhen: (previous, current) => previous.currentUser!.balance != current.currentUser!.balance,
              builder: (context, state) {
                return Text(
                  thousandDigitFormatter.format(state.currentUser!.balance),
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.w600, fontSize: 30),
                );
              }),
          SizedBox(height: screenHeight * 0.01),
          Text(
            Currency.AED.name,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
