import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // For BlocSelector
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../../../config/themes/colors.dart';
import '../../../../../services/user/model/user_role.dart';
import '../../../../../state/auth/auth_bloc.dart';
import 'variants.dart'; // Assuming 'variants.dart' contains ButtonType and color definitions

class RoundedTextButton1 extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final ButtonType type;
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
  final double horizontalPadding; // Horizontal padding for text and suffixIcon

  const RoundedTextButton1(
    this.text, {
    super.key,
    required this.onPressed,
    this.type = ButtonType.primary,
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
    this.horizontalPadding = 0.0, // Default horizontal padding
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AuthBloc, AuthState, UserRole?>(
      selector: (state) => state.activeRole, // Select the active user role
      builder: (context, activeRole) {
        // Define default button colors for Tipper and Service Provider roles
        final Color buttonColor = activeRole == UserRole.SERVICE_PROVIDER
            ? AppColors.systemRedColorForSP // Red for Service Provider
            : (activeRole == UserRole.TIPPER
                ? Colors.black // Black for Tipper
                : buttonColors[type]!); // Default color if none of the above

        final Color textButtonColor = activeRole == UserRole.SERVICE_PROVIDER
            ? Colors.black // Text color black for Service Provider
            : (activeRole == UserRole.TIPPER
                ? Colors.black // Text color black for Tipper
                : buttonTextColor[type]!);

        final Color borderColor = activeRole == UserRole.SERVICE_PROVIDER
            ? Colors.black // Black border for Service Provider
            : (activeRole == UserRole.TIPPER
                ? Colors.black // Black border for Tipper
                : (outlineColor ?? buttonOutlineColor[type]!));

        return SizedBox(
          height: height, // Apply height if provided
          child: OutlinedButton(
            onPressed: !disabled! ? onPressed : null,
            style: ButtonStyle(
              side: MaterialStateProperty.all<BorderSide>(
                BorderSide(
                  color: hasBlackBorder
                      ? AppColors.systemRedColorForSP
                      : borderColor,
                  width: 1.0,
                ),
              ),
              backgroundColor: MaterialStateProperty.all(buttonColor),
              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8.0),
                ),
              ),
              padding: MaterialStateProperty.all(EdgeInsets.zero),
            ),
            child: Row(
              mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.center,
              children: [
                if (loading! || prefixIcon != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: loading!
                        ? SpinKitFadingCircle(
                            color: textButtonColor,
                            size: 20.0,
                          )
                        : Icon(
                            prefixIcon,
                            size: 20,
                            color: textButtonColor,
                          ),
                  ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Text(
                    text,
                    style:
                        (textStyle ?? Theme.of(context).textTheme.titleMedium!)
                            .copyWith(
                      color: textButtonColor,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
                if (suffixIcon != null)
                  Padding(
                    padding: EdgeInsets.only(right: horizontalPadding),
                    child: Icon(
                      suffixIcon,
                      size: 20,
                      color: textButtonColor,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
