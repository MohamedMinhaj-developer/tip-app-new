import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

class ProfileName extends StatelessWidget {
  const ProfileName({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TipBloc, TipState>(
      buildWhen: (previous, current) =>
          previous.scannedUser.data?.firstName != current.scannedUser.data?.firstName || previous.scannedUser.data?.lastName != current.scannedUser.data?.lastName,
      builder: (context, state) {
        return Text(
          state.scannedUser.data?.fullName() ?? "",
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),
        );
      },
    );
  }
}
