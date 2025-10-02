import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/keys.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/auth/auth.service.dart';

part 'password_reset_event.dart';
part 'password_reset_state.dart';

class PasswordResetBloc extends Bloc<PasswordResetEvent, PasswordResetState> {
  PasswordResetBloc() : super(PasswordResetState()) {
    on<FormSubmit>((event, emit) async {
      emit(state.copyWith(loading: true));
      if (state.formKey!.currentState!.validate()) {
        final result = await AuthService.forgotPassword(state.emailController.text);
        if (result != null && event.context.mounted) {
          Navigator.of(event.context).pushNamed(Routes.passwordResetVerification);
        }
      }
      emit(state.copyWith(loading: false));
    });
    on<VerificationSubmit>((event, emit) async {
      emit(state.copyWith(loading: true));
      if (state.otp.isNotEmpty && state.otp.length == 6) {
        final result = await AuthService.verifyOTP(state.emailController.text, state.otp);
        if (result != null && event.context.mounted) {
          Navigator.of(event.context).pushReplacementNamed(Routes.passwordResetCompletion);
        }
      } else {
        Toast.error(AppLocalizations.of(event.context)!.pleaseEnterTheOTPYouReceivedToProceed);
      }
      emit(state.copyWith(loading: false));
    });
    on<ResetPasswordComplete>((event, emit) async {
      emit(state.copyWith(loading: true));
      if (state.completionFormKey!.currentState!.validate()) {
        final result = await AuthService.resetPassword(state.emailController.text, state.otp, state.passwordController.text);
        if (result != null && event.context.mounted) {
          Navigator.of(event.context).popUntil((route) => route.isFirst);
        }
        Toast.success(AppLocalizations.of(GlobalKeys.navigatorKey.currentContext!)!.passwordResetSuccessfully);
      }
      emit(state.copyWith(loading: false));
    });
    on<SetOTP>((event, emit) {
      emit(state.copyWith(otp: event.otp));
    });
    on<ResendOTP>((event, emit) async {
      emit(state.copyWith(resendingOTP: true));
      await AuthService.forgotPassword(state.emailController.text);
      if (event.context.mounted) {
        Toast.success(AppLocalizations.of(event.context)!.otpResent);
      }
      emit(state.copyWith(resendingOTP: false));
    });
    on<SetFormKey>((event, emit) {
      emit(state.copyWith(formKey: event.key));
    });
    on<SetCompletionFormKey>((event, emit) {
      emit(state.copyWith(completionFormKey: event.key));
    });
    on<ToggleShowPassword>((event, emit) {
      emit(state.copyWith(showPassword: !state.showPassword));
    });
    on<ToggleShowConfirmPassword>((event, emit) {
      emit(state.copyWith(showConfirmPassword: !state.showConfirmPassword));
    });
    on<ForceReload>((event, emit) {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
    on<Reset>((event, emit) {
      emit(PasswordResetState());
    });
  }
}
