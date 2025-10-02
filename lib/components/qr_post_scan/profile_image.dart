import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

class ProfileImage extends StatelessWidget {
  const ProfileImage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TipBloc, TipState>(
      buildWhen: (previous, current) =>
          previous.scannedUser.data?.profilePictureURL !=
          current.scannedUser.data?.profilePictureURL,
      builder: (context, state) {
        return SizedBox(
          height: 100,
          width: 100,
          child: CustomNetworkImage(
            url: state.scannedUser.data?.profilePictureURL,
            radius: BorderRadius.circular(75),
            errorWidget: Image.asset(
              'assets/images/profile.png',
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  }
}
