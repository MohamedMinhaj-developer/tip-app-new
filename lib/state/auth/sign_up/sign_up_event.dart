part of 'sign_up_bloc.dart';

class SignUpEvent {
  const SignUpEvent();
}

class StepOneFormSubmit extends SignUpEvent {
  final AuthType type;
  final BuildContext context;
  const StepOneFormSubmit(this.context, this.type);
}

class StepTwoFormSubmit extends SignUpEvent {
  final BuildContext context;
  const StepTwoFormSubmit(this.context);
}

class StepThreeFormSubmit extends SignUpEvent {
  final BuildContext context;
  const StepThreeFormSubmit(this.context);
}

class CompleteSignUp extends SignUpEvent {
  final BuildContext context;
  const CompleteSignUp(this.context);
}

class ToggleShowPassword extends SignUpEvent {}

class ToggleShowConfirmPassword extends SignUpEvent {}

class ToggleUseSameNumber extends SignUpEvent {
  final bool? value;
  const ToggleUseSameNumber({this.value});
}

class SetPhoneNumber extends SignUpEvent {
  final String phone;
  const SetPhoneNumber(this.phone);
}

class SetWhatsappNumber extends SignUpEvent {
  final String whatsapp;
  const SetWhatsappNumber(this.whatsapp);
}

class SetProfileImage extends SignUpEvent {
  final File image;
  const SetProfileImage(this.image);
}

class RemoveProfileImage extends SignUpEvent {}

class ToggleEditMode extends SignUpEvent {}

class SetStep1FormKey extends SignUpEvent {
  final GlobalKey<FormState> key;
  const SetStep1FormKey(this.key);
}

class SetStep2FormKey extends SignUpEvent {
  final GlobalKey<FormState> key;
  const SetStep2FormKey(this.key);
}

class SetStep3FormKey extends SignUpEvent {
  final GlobalKey<FormState> key;
  const SetStep3FormKey(this.key);
}

class SetConfirmationFormKey extends SignUpEvent {
  final GlobalKey<FormState> key;
  const SetConfirmationFormKey(this.key);
}

class ForceReload extends SignUpEvent {}

class Reset extends SignUpEvent {}

class GetPasswordValidationStatus extends SignUpEvent {
  final bool? isValidate;
  const GetPasswordValidationStatus(this.isValidate);
}
