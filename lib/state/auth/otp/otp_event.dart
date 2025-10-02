part of 'otp_bloc.dart';

class OTPEvent {
  const OTPEvent();
}

class FormSubmit extends OTPEvent {
  final BuildContext context;
  const FormSubmit(this.context);
}

class Reset extends OTPEvent {}
