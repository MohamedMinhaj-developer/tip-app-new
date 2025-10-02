// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:tipapp/components/common/core/core.dart';
// import 'package:tipapp/state/auth/auth_bloc.dart';
// import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

// class PrimaryAction extends StatelessWidget {
//   const PrimaryAction({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SignUpBloc, SignUpState>(
//       buildWhen: (previous, current) =>
//           previous.loading != current.loading ||
//           previous.attemptedType != current.attemptedType,
//       builder: (context, state) {
//         final b = context.read<SignUpBloc>();
//         return Column(
//           children: [
//             RoundedTextButton(
//               AppLocalizations.of(context)!.signUp,
//               loading: state.loading && state.attemptedType == AuthType.EMAIL,
//               disabled: state.loading,
//               onPressed: () {
//                 b.add(StepOneFormSubmit(context, AuthType.EMAIL));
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
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class PrimaryAction extends StatelessWidget {
  const PrimaryAction({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpBloc, SignUpState>(
      listener: (context, state) {
        // TODO: implement listener
        print('state///: ${state.isPasswordValid}');
      },
      child: BlocBuilder<SignUpBloc, SignUpState>(
        buildWhen: (previous, current) =>
            previous.loading != current.loading ||
            previous.attemptedType != current.attemptedType ||
            previous.isPasswordValid != current.isPasswordValid,
        builder: (context, state) {
          final b = context.read<SignUpBloc>();
          return Column(
            children: [
              RoundedTextButton(
                AppLocalizations.of(context)!.signUp,
                loading: state.loading && state.attemptedType == AuthType.EMAIL,
                disabled: state.loading || !state.isPasswordValid,
                onPressed: () {
                  b.add(StepOneFormSubmit(context, AuthType.EMAIL));
                },
                color: state.isPasswordValid
                    ? Colors.black
                    : const Color.fromARGB(255, 174, 172, 172),
              ),
            ],
          );
        },
      ),
    );
  }
}
