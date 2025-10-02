import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/user/model/user_role.dart';
import '../../state/auth/auth_bloc.dart';

class Branding extends StatelessWidget {
  final double? width;
  final double? height;
  final String? text;
  final TextStyle? textStyle;
  final bool showText;

  const Branding({
    super.key,
    this.width = 80.0,
    this.height = 80.0,
    this.text = 'The Tipping App',
    this.textStyle,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AuthBloc, AuthState, UserRole?>(
      selector: (state) => state.activeRole,
      builder: (context, activeRole) {
        final String imagePath = activeRole == UserRole.SERVICE_PROVIDER
            ? 'assets/images/New-TipApp2.png'
            : activeRole == UserRole.TIPPER
                ? 'assets/images/tipper_logo1.png'
                : 'assets/images/logo-rounded2.png';

        return Column(
          children: [
            Image.asset(
              imagePath,
              width: width,
              height: height,
            ),
            if (showText && text != null && text!.isNotEmpty)
              Text(
                text!,
                style: textStyle ??
                    Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(fontWeight: FontWeight.bold),
              ),
          ],
        );
      },
    );
  }
}
