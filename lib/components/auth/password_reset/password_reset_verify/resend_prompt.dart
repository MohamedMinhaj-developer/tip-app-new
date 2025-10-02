import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/password_reset/password_reset_bloc.dart';

class ResendPrompt extends StatelessWidget {
  const ResendPrompt({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppLocalizations.of(context)!.didntGetAnOTP,
          style: Theme.of(context).textTheme.bodyLargeQuaternary,
        ),
        TextButton(
          onPressed: () => context.read<PasswordResetBloc>().add(ResendOTP(context)),
          style: TextButton.styleFrom(
            overlayColor: Colors.transparent,
          ),
          child: Text(
            AppLocalizations.of(context)!.resendOTP,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontWeight: FontWeight.w900,
                  decoration: TextDecoration.underline,
                ),
          ),
        ),
        BlocBuilder<PasswordResetBloc, PasswordResetState>(
          buildWhen: (previous, current) => previous.resendingOTP != current.resendingOTP,
          builder: (context, state) {
            return state.resendingOTP
                ? const Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: SizedBox(
                      height: 12,
                      width: 12,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : const SizedBox();
          },
        ),
      ],
    );
  }
}
