// import 'package:flutter/material.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// class PasswordValidator extends StatelessWidget {
//   final String? password;
//   final bool? showValidationMessages;

//   const PasswordValidator({
//     Key? key,
//     this.password,
//     this.showValidationMessages,
//   }) : super(key: key);

//   bool get hasUppercase => password?.contains(RegExp(r'[A-Z]')) ?? false;
//   bool get hasLowercase => password?.contains(RegExp(r'[a-z]')) ?? false;
//   bool get hasNumber => password?.contains(RegExp(r'[0-9]')) ?? false;
//   bool get hasMinLength => (password?.length ?? 0) >= 8;

//   @override
//   Widget build(BuildContext context) {
//     if (!showValidationMessages) return SizedBox.shrink();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildValidationMessage(
//           context,
//           AppLocalizations.of(context)!
//               .passwordMustContainAtLeastOneUppercaseLetter,
//           hasUppercase,
//         ),
//         _buildValidationMessage(
//           context,
//           AppLocalizations.of(context)!
//               .passwordMustContainAtLeastOneLowercaseLetter,
//           hasLowercase,
//         ),
//         _buildValidationMessage(
//           context,
//           AppLocalizations.of(context)!.passwordMustContainAtLeastOneNumber,
//           hasNumber,
//         ),
//         _buildValidationMessage(
//           context,
//           AppLocalizations.of(context)!.passwordMustBeAtLeast8CharactersLong,
//           hasMinLength,
//         ),
//       ],
//     );
//   }

//   Widget _buildValidationMessage(
//       BuildContext context, String message, bool isValid) {
//     return Text(
//       message,
//       style: TextStyle(color: isValid ? Colors.green : Colors.red),
//     );
//   }
// }
