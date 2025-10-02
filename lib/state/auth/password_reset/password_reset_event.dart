part of 'password_reset_bloc.dart';

class PasswordResetEvent {
  const PasswordResetEvent();
}

class FormSubmit extends PasswordResetEvent {
  final BuildContext context;
  const FormSubmit(this.context);
}

class SetOTP extends PasswordResetEvent {
  final String otp;
  const SetOTP(this.otp);
}

class VerificationSubmit extends PasswordResetEvent {
  final BuildContext context;
  const VerificationSubmit(this.context);
}

class ResetPasswordComplete extends PasswordResetEvent {
  final BuildContext context;
  const ResetPasswordComplete(this.context);
}

class ResendOTP extends PasswordResetEvent {
  final BuildContext context;
  const ResendOTP(this.context);
}

class SetFormKey extends PasswordResetEvent {
  final GlobalKey<FormState> key;
  const SetFormKey(this.key);
}

class SetCompletionFormKey extends PasswordResetEvent {
  final GlobalKey<FormState> key;
  const SetCompletionFormKey(this.key);
}

class ToggleShowPassword extends PasswordResetEvent {}

class ToggleShowConfirmPassword extends PasswordResetEvent {}

class ForceReload extends PasswordResetEvent {}

class Reset extends PasswordResetEvent {}
