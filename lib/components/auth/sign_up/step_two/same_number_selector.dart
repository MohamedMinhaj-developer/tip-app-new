import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class SameNumberSelector extends StatelessWidget {
  const SameNumberSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.phone != current.phone || previous.useSameNumber != current.useSameNumber,
      builder: (context, state) {
        return Align(
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(
                  value: state.useSameNumber,
                  onChanged: state.phone.isNotEmpty
                      ? (bool? value) {
                          context.read<SignUpBloc>().add(const ToggleUseSameNumber());
                          if (value!) {
                            context.read<SignUpBloc>().add(SetWhatsappNumber(state.phone));
                          } else {
                            context.read<SignUpBloc>().add(const SetWhatsappNumber(''));
                          }
                        }
                      : null,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)!.useSameNumber,
                style: Theme.of(context).textTheme.titleSmallQuaternary.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}
