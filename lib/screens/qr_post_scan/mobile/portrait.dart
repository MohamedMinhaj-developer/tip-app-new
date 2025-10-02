import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/common/error_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/qr_post_scan/qr_post_scan.dart';
import 'package:tipapp/components/common/branding.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Branding(
          width: 108.0,
          height: 108.0,
          text: 'The Tipping App',
        ),
        const SizedBox(height: 30),
        BlocBuilder<TipBloc, TipState>(
          buildWhen: (previous, current) => previous.scannedUser != current.scannedUser,
          builder: (context, state) {
            if (state.scannedUser.loading) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: universalPadding),
                child: CircularProgressIndicator(),
              );
            }
            if (state.scannedUser.error != null) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: universalPadding),
                child: CustomErrorWidget(
                  error: state.scannedUser.error!,
                  buttonText: AppLocalizations.of(context)!.backToHome,
                  onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                ),
              );
            }
            return const Column(
              children: [
                ProfileImage(),
                SizedBox(height: 20),
                ProfileName(),
                SizedBox(height: 30),
                ProfileDetails(),
                SizedBox(height: 30),
                PrimaryAction(),
                SizedBox(height: universalPadding),
              ],
            );
          },
        ),
      ],
    );
  }
}
