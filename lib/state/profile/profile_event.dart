part of 'profile_bloc.dart';

abstract class ProfileEvent {
  const ProfileEvent();
}

class FormSubmit extends ProfileEvent {
  final BuildContext context;
  const FormSubmit(this.context);
}

class SetPhoneNumber extends ProfileEvent {
  final String phone;
  const SetPhoneNumber(this.phone);
}

class SetWhatsappNumber extends ProfileEvent {
  final String whatsapp;
  const SetWhatsappNumber(this.whatsapp);
}

class SetProfileImage extends ProfileEvent {
  final File image;
  const SetProfileImage(this.image);
}

class RemoveProfileImage extends ProfileEvent {}

class ToggleEditMode extends ProfileEvent {
  final bool? editMode;
  const ToggleEditMode({this.editMode});
}

class SetFormKey extends ProfileEvent {
  final GlobalKey<FormState> key;
  const SetFormKey(this.key);
}

class SyncCurrentUserDetails extends ProfileEvent {}

class ForceReload extends ProfileEvent {}

class Reset extends ProfileEvent {}