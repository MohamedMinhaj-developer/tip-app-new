import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:optional/optional_internal.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/storage/dto/upload.dart';
import 'package:tipapp/services/storage/storage.service.dart';
import 'package:tipapp/services/user/model/bank_details.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileState()) {
    on<SetPhoneNumber>((event, emit) {
      emit(state.copyWith(phone: event.phone));
    });
    on<SetWhatsappNumber>((event, emit) {
      emit(state.copyWith(whatsapp: event.whatsapp));
    });
    on<SetProfileImage>((event, emit) async {
      emit(state.copyWith(profileImage: Optional.ofNullable(event.image)));
    });
    on<RemoveProfileImage>((event, emit) {
      emit(state.copyWith(profileImage: const Optional.empty()));
    });
    on<ToggleEditMode>((event, emit) {
      emit(state.copyWith(editMode: event.editMode ?? !state.editMode));
    });
    on<FormSubmit>((event, emit) async {
      if (state.formKey!.currentState!.validate()) {
        emit(state.copyWith(loading: true));
        final authBloc = BlocProvider.of<AuthBloc>(event.context);
        UploadResponse? uploadResponse;
        if (state.profileImage != null) {
          uploadResponse = await StorageService.uploadFile(state.profileImage!);
        }
        final response = await UserService.updateCurrentUserProfile(User(
          keyCloakID: authBloc.state.currentUser!.keyCloakID,
          username: authBloc.state.currentUser!.username,
          firstName: state.firstNameController.text,
          lastName: state.lastNameController.text,
          address: state.addressController.text,
          phone: state.phone,
          whatsapp: state.whatsapp,
          country: state.countryController.text,
          city: state.cityController.text,
          bio: state.bioController.text,
          profilePictureURL: uploadResponse?.fileUrl ?? "",
          dateOfBirth: state.dobController.text,
          bankDetails: BankDetails(
            accountNumber: state.accountNumberController.text,
            bankName: state.bankNameController.text,
            ibanNumber: state.ibanController.text,
          ),
        ));
        if (response != null && event.context.mounted) {
          authBloc.add(SetCurrentUser(response));
          Toast.success(
              AppLocalizations.of(event.context)!.profileUpdatedSuccessfully);
          add(const ToggleEditMode());
        }
        emit(state.copyWith(loading: false));
      }
    });
    on<SetFormKey>((event, emit) {
      emit(state.copyWith(formKey: event.key));
    });
    on<SyncCurrentUserDetails>((event, emit) {
      final currentUser =
          BlocProvider.of<AuthBloc>(GlobalKeys.navigatorKey.currentContext!)
              .state
              .currentUser;
      if (currentUser != null) {
        state.firstNameController.text = currentUser.firstName;
        state.lastNameController.text = currentUser.lastName;

        state.addressController.text = currentUser.address
            .split(',')
            .map((line) => line.trim())
            .join('\n')
            .trim();
        // currentUser.address.split(',').join('\n');

        state.countryController.text = currentUser.country;
        state.cityController.text = currentUser.city;
        state.bioController.text = currentUser.bio;
        state.dobController.text = currentUser.dateOfBirth;
        state.bankNameController.text = currentUser.bankDetails?.bankName ?? "";
        state.accountNumberController.text =
            currentUser.bankDetails?.accountNumber ?? "";
        state.ibanController.text = currentUser.bankDetails?.ibanNumber ?? "";
        emit(state.copyWith(
          phone: currentUser.phone,
          whatsapp: currentUser.whatsapp,
        ));
      }
    });
    on<ForceReload>((event, emit) async {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
    on<Reset>((event, emit) async {
      emit(ProfileState());
    });
  }
}
