import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otp_pin_field/otp_pin_field.dart';
import 'package:tipapp/state/auth/password_reset/password_reset_bloc.dart';

class OTPInput extends StatelessWidget {
  const OTPInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PasswordResetBloc, PasswordResetState>(
      buildWhen: (previous, current) => previous.otp != current.otp,
      builder: (context, state) {
        return OtpPinField(
          maxLength: 6,
          otpPinFieldDecoration: OtpPinFieldDecoration.defaultPinBoxDecoration,
          otpPinFieldStyle: OtpPinFieldStyle(
            textStyle: Theme.of(context).textTheme.headlineMedium!,
            fieldBorderRadius: 8
          ),
          onChange: (String code) {
            context.read<PasswordResetBloc>().add(SetOTP(code));
          },
          onSubmit: (text) {},
        );
      },
    );
  }
}
