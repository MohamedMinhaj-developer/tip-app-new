// import 'package:flutter/material.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:tipapp/components/common/core/buttons/buttons.dart';
// import 'package:tipapp/components/common/core/buttons/rounded_text_button/variants.dart';
// import 'package:tipapp/config/themes/themes.dart';
// import 'package:tipapp/constants/constants.dart';

// void showQuestionDialog(
//   BuildContext context, {
//   required String question,
//   required Function(BuildContext dialogContext) onYes,
//   required Function(BuildContext dialogContext) onNo,
// }) {
//   showDialog(
//     context: context,
//     barrierDismissible: false, // Prevent accidental dismissal.
//     builder: (BuildContext dialogContext) {
//       return AlertDialog(
//         backgroundColor: AppColors.background,
//         content: Container(
//           width: double.infinity,
//           constraints: const BoxConstraints(maxWidth: 300),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: <Widget>[
//               Image.asset(
//                 'assets/images/popup.png',
//                 height: 100,
//                 width: 100,
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 question,
//                 textAlign: TextAlign.center,
//                 style: Theme.of(dialogContext).textTheme.headlineSmallSecondary,
//               ),
//             ],
//           ),
//         ),
//         actions: <Widget>[
//           Center(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: <Widget>[
//                 RoundedTextButton(
//                   AppLocalizations.of(dialogContext)!.yes,
//                   onPressed: () {
//                     onYes(dialogContext); // Pass dialog context to onYes.
//                   },
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: universalPadding,
//                     vertical: 8,
//                   ),
//                   color: AppColors.systemRedColorForSP,
//                 ),
//                 const SizedBox(height: 8),
//                 RoundedTextButton(
//                   AppLocalizations.of(dialogContext)!.no,
//                   type: ButtonType.secondary,
//                   onPressed: () {
//                     onNo(dialogContext); // Pass dialog context to onNo.
//                   },
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: universalPadding,
//                     vertical: 8,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
//     },
//   );
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tipapp/components/common/core/buttons/buttons.dart';
import 'package:tipapp/components/common/core/buttons/rounded_text_button/variants.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/user/model/user_role.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

// void showQuestionDialog(
//   BuildContext context, {
//   required String question,
//   required Function(BuildContext dialogContext) onYes,
//   required Function(BuildContext dialogContext) onNo,
// }) {
//   showDialog(
//     context: context,
//     barrierDismissible: false, // Prevent accidental dismissal.
//     builder: (BuildContext dialogContext) {
//       return BlocSelector<AuthBloc, AuthState, UserRole?>(
//         selector: (state) => state.activeRole, // Select active user role
//         builder: (context, activeRole) {
//           // Determine the image and button color based on the role
//           final String imagePath;
//           final Color buttonColor;

//           switch (activeRole) {
//             case UserRole.SERVICE_PROVIDER:
//               imagePath = 'assets/images/svg/sign_out_sp.svg';

//               buttonColor = AppColors.systemRedColorForSP;

//               break;
//             case UserRole.TIPPER:
//               imagePath = 'assets/images/svg/sign_out.svg';
//               buttonColor = AppColors.systemBlueColorForTipper;
//               break;
//             default:
//               imagePath = 'assets/images/popup.png'; // Default fallback
//               buttonColor = AppColors.primary;
//           }

//           return AlertDialog(
//             backgroundColor: AppColors.background,
//             content: Container(
//               width: double.infinity,
//               constraints: const BoxConstraints(maxWidth: 300),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: <Widget>[
//                   SvgPicture.asset(
//                     imagePath,
//                     height: 100,
//                     width: 100,
//                     fit: BoxFit.contain,
//                     placeholderBuilder: (context) => Icon(
//                       Icons.error,
//                       size: 80,
//                       // color: buttonColor,
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     question,
//                     textAlign: TextAlign.center,
//                     style: Theme.of(dialogContext)
//                         .textTheme
//                         .headlineSmallSecondary,
//                   ),
//                 ],
//               ),
//             ),
//             actions: <Widget>[
//               Center(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: <Widget>[
//                     RoundedTextButton(
//                       AppLocalizations.of(dialogContext)!.yes,
//                       onPressed: () {
//                         onYes(dialogContext);
//                       },
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: universalPadding,
//                         vertical: 8,
//                       ),
//                       color: buttonColor, // Dynamic button color
//                     ),
//                     const SizedBox(height: 8),
//                     RoundedTextButton(
//                       AppLocalizations.of(dialogContext)!.no,
//                       type: ButtonType.secondary,
//                       onPressed: () {
//                         onNo(dialogContext);
//                       },
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: universalPadding,
//                         vertical: 8,
//                       ),
//                       textColor: buttonColor,
//                       outlineColor: activeRole == UserRole.SERVICE_PROVIDER
//                           ? AppColors.systemRedColorForSP
//                           : AppColors.systemBlueColorForTipper,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           );
//         },
//       );
//     },
//   );
// }
void showQuestionDialog(
  BuildContext context, {
  required String question,
  required Function(BuildContext dialogContext) onYes,
  required Function(BuildContext dialogContext) onNo,
  String? imagePathOverride, // New parameter to override the image path
}) {
  showDialog(
    context: context,
    barrierDismissible: false, // Prevent accidental dismissal.
    builder: (BuildContext dialogContext) {
      return BlocSelector<AuthBloc, AuthState, UserRole?>(
        selector: (state) => state.activeRole, // Select active user role
        builder: (context, activeRole) {
          // Initialize default values
          String imagePath = 'assets/images/popup.png'; // Default image
          Color buttonColor = AppColors.primary; // Default button color

          if (imagePathOverride != null) {
            // Use the provided image path if it's passed
            imagePath = imagePathOverride;
            switch (activeRole) {
              case UserRole.SERVICE_PROVIDER:
                imagePath = 'assets/images/svg/popup.svg';
                buttonColor = AppColors.systemRedColorForSP;
                break;
              case UserRole.TIPPER:
                imagePath = 'assets/images/svg/popup_sp.svg';
                buttonColor = AppColors.systemBlueColorForTipper;
                break;
              default:
                buttonColor = AppColors.primary;
            }
          } else {
            // Determine the image and button color based on the role
            switch (activeRole) {
              case UserRole.SERVICE_PROVIDER:
                imagePath = 'assets/images/svg/sign_out_sp.svg';
                buttonColor = AppColors.systemRedColorForSP;
                break;
              case UserRole.TIPPER:
                imagePath = 'assets/images/svg/sign_out.svg';
                buttonColor = AppColors.systemBlueColorForTipper;
                break;
              default:
                buttonColor = AppColors.primary;
            }
          }

          return AlertDialog(
            backgroundColor: AppColors.background,
            content: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 300),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SvgPicture.asset(
                    imagePath,
                    height: 100,
                    width: 100,
                    fit: BoxFit.contain,
                    placeholderBuilder: (context) => Icon(
                      Icons.error,
                      size: 80,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    question,
                    textAlign: TextAlign.center,
                    style: Theme.of(dialogContext)
                        .textTheme
                        .headlineSmallSecondary,
                  ),
                ],
              ),
            ),
            actions: <Widget>[
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    RoundedTextButton(
                      AppLocalizations.of(dialogContext)!.yes,
                      onPressed: () {
                        onYes(dialogContext);
                      },
                      padding: const EdgeInsets.symmetric(
                        horizontal: universalPadding,
                        vertical: 8,
                      ),
                      color: buttonColor, // Dynamic button color
                    ),
                    const SizedBox(height: 8),
                    RoundedTextButton(
                      AppLocalizations.of(dialogContext)!.no,
                      type: ButtonType.secondary,
                      onPressed: () {
                        onNo(dialogContext);
                      },
                      padding: const EdgeInsets.symmetric(
                        horizontal: universalPadding,
                        vertical: 8,
                      ),
                      textColor: buttonColor,
                      outlineColor: activeRole == UserRole.SERVICE_PROVIDER
                          ? AppColors.systemRedColorForSP
                          : AppColors.systemBlueColorForTipper,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
