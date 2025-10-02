// import 'package:flutter/material.dart';
// import 'package:flutter_spinkit/flutter_spinkit.dart';

// import 'variants.dart';

// class RoundedTextButton extends StatelessWidget {
//   final VoidCallback onPressed;
//   final String text;
//   final ButtonType type;
//   final Color? color;
//   final Color? textColor;
//   final Color? outlineColor;
//   final TextStyle? textStyle;
//   final EdgeInsetsGeometry? padding;
//   final BorderRadius? borderRadius;
//   final IconData? prefixIcon;
//   final IconData? suffixIcon;
//   final bool? loading;
//   final bool? disabled;
//   final double? height; // Optional height property
//   final MainAxisAlignment? mainAxisAlignment;
//   final bool hasBlackBorder; // New property to toggle black border

//   final double horizontalPadding; // Horizontal padding for text and suffixIcon

//   const RoundedTextButton(
//     this.text, {
//     super.key,
//     required this.onPressed,
//     this.type = ButtonType.primary,
//     this.color,
//     this.textColor,
//     this.outlineColor,
//     this.textStyle,
//     this.padding,
//     this.borderRadius,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.loading = false,
//     this.disabled = false,
//     this.height = 50.0, // Initialize height property
//     this.mainAxisAlignment,
//     this.hasBlackBorder = false, // Default to no black border
//     this.horizontalPadding = 0.0, // Default horizontal padding
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: height, // Apply height if provided
//       child: OutlinedButton(
//         onPressed: !disabled! ? onPressed : null,
//         style: ButtonStyle(
//           side: MaterialStateProperty.all<BorderSide>(
//             BorderSide(
//               color: hasBlackBorder
//                   ? Colors.black // Use black border if toggle is enabled
//                   : (outlineColor ?? color ?? buttonOutlineColor[type]!),
//               width: 1.0,
//             ),
//           ),
//           backgroundColor:
//               MaterialStateProperty.all(color ?? buttonColors[type]!),
//           shape: MaterialStateProperty.all<RoundedRectangleBorder>(
//             RoundedRectangleBorder(
//               borderRadius: borderRadius ?? BorderRadius.circular(8.0),
//             ),
//           ),
//           padding: MaterialStateProperty.all(
//               EdgeInsets.zero), // Remove internal padding
//         ),
//         child: Row(
//           mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.center,
//           children: [
//             if (loading! || prefixIcon != null)
//               Padding(
//                 padding: const EdgeInsets.only(right: 8),
//                 child: loading!
//                     ? SpinKitFadingCircle(
//                         color: textColor ?? buttonTextColor[type]!,
//                         size: 20.0,
//                       )
//                     : Icon(
//                         prefixIcon,
//                         size: 20,
//                         color: textColor ?? buttonTextColor[type]!,
//                       ),
//               ),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
//               child: Text(
//                 text,
//                 style: (textStyle ?? Theme.of(context).textTheme.titleMedium!)
//                     .copyWith(
//                   color: textColor ?? buttonTextColor[type]!,
//                   fontWeight: FontWeight.w300,
//                 ),
//               ),
//             ),
//             if (suffixIcon != null)
//               Padding(
//                 padding: EdgeInsets.only(right: horizontalPadding),
//                 child: Icon(
//                   suffixIcon,
//                   size: 20,
//                   color: textColor ?? buttonTextColor[type]!,
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../../../config/themes/colors.dart';
import 'variants.dart';

class RoundedTextButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final ButtonType type;
  final Color? color;
  final Color? textColor;
  final Color? outlineColor;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool? loading;
  final bool? disabled;
  final double? height; // Optional height property
  final MainAxisAlignment? mainAxisAlignment;
  final bool hasBlackBorder; // New property to toggle black border
  final bool hasRedBorder;

  final double horizontalPadding; // Horizontal padding for text and suffixIcon

  const RoundedTextButton(
    this.text, {
    super.key,
    required this.onPressed,
    this.type = ButtonType.primary,
    this.color,
    this.textColor,
    this.outlineColor,
    this.textStyle,
    this.padding,
    this.borderRadius,
    this.prefixIcon,
    this.suffixIcon,
    this.loading = false,
    this.disabled = false,
    this.height = 50.0, // Initialize height property
    this.mainAxisAlignment,
    this.hasBlackBorder = false, // Default to no black border
    this.hasRedBorder = false,
    this.horizontalPadding = 0.0, // Default horizontal padding
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height, // Apply height if provided
      child: OutlinedButton(
        onPressed: !disabled! ? onPressed : null,
        style: ButtonStyle(
          side: MaterialStateProperty.all<BorderSide>(
            BorderSide(
              color: hasBlackBorder
                  ? AppColors
                      .systemBlueColorForTipper // Use black border if toggle is enabled
                  : (outlineColor ?? color ?? buttonOutlineColor[type]!),
              width: 1.0,
            ),
          ),
          backgroundColor:
              MaterialStateProperty.all(color ?? buttonColors[type]!),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(8.0),
            ),
          ),
          padding: MaterialStateProperty.all(
              EdgeInsets.zero), // Remove internal padding
        ),
        child: Row(
          mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.center,
          children: [
            if (loading! || prefixIcon != null)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: loading!
                    ? SpinKitFadingCircle(
                        color: textColor ?? buttonTextColor[type]!,
                        size: 20.0,
                      )
                    : Icon(
                        prefixIcon,
                        size: 20,
                        color: textColor ?? buttonTextColor[type]!,
                      ),
              ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Text(
                text,
                style: (textStyle ?? Theme.of(context).textTheme.titleMedium!)
                    .copyWith(
                  color: textColor ?? buttonTextColor[type]!,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (suffixIcon != null)
              Padding(
                padding: EdgeInsets.only(right: horizontalPadding),
                child: Icon(
                  suffixIcon,
                  size: 20,
                  color: textColor ?? buttonTextColor[type]!,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
