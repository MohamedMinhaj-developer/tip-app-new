import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:optional/optional_internal.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/services/storage/dto/upload.dart';
import 'package:tipapp/services/storage/storage.service.dart';
import 'package:tipapp/services/user/model/bank_details.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc() : super(SignUpState()) {
    on<StepOneFormSubmit>((event, emit) async {
      final authbloc = BlocProvider.of<AuthBloc>(event.context);
      emit(state.copyWith(loading: true, attemptedType: event.type));
      if (event.type == AuthType.EMAIL) {
        if (state.step1FormKey!.currentState!.validate()) {
          final result = await AuthService.initiateSignUp(
              state.emailController.text, state.passwordController.text);
          if (result != null && event.context.mounted) {
            await CacheService.setAPIAccessToken(result.accessToken);
            if (event.context.mounted) {
              authbloc.add(
                  Authenticate(event.context, result.user, isSignUp: true));
            }
          }
        }
      } else {
        final userCredential =
            await AuthBloc.getSocialUserCredential(event.context, event.type);

        print('userCredential/////////// ${userCredential?.user}');
        if (userCredential?.user != null && event.context.mounted) {
          final result = await AuthService.initiateSocialLogin(
              userCredential!.user!.email!);
          if (result != null && event.context.mounted) {
            await CacheService.setAPIAccessToken(result.accessToken);
            User? user = await AuthService.getCurrentUser(useCache: false);
            user ??= result.user;
            if (event.context.mounted) {
              authbloc.add(Authenticate(
                  event.context, user.inflate(userCredential.user!),
                  isSignUp: true));
            }
          }
        }
      }
      emit(state.copyWith(loading: false));
    });
    on<ToggleShowPassword>((event, emit) {
      emit(state.copyWith(showPassword: !state.showPassword));
    });
    on<ToggleShowConfirmPassword>((event, emit) {
      emit(state.copyWith(showConfirmPassword: !state.showConfirmPassword));
    });
    on<ToggleUseSameNumber>((event, emit) {
      emit(state.copyWith(useSameNumber: event.value ?? !state.useSameNumber));
    });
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
    on<StepTwoFormSubmit>((event, emit) async {
      if (state.step2FormKey!.currentState!.validate()) {
        final authBloc = BlocProvider.of<AuthBloc>(event.context);
        if (authBloc.state.activeRole == UserRole.SERVICE_PROVIDER) {
          Navigator.of(event.context).pushNamed(Routes.signUpStep3);
        } else {
          Navigator.of(event.context).pushNamed(Routes.signUpConfirmation);
        }
      }
    });
    on<StepThreeFormSubmit>((event, emit) async {
      if (state.step3FormKey!.currentState!.validate()) {
        Navigator.of(event.context).pushNamed(Routes.signUpConfirmation);
      }
    });
    on<CompleteSignUp>((event, emit) async {
      emit(state.copyWith(loading: true));
      final authBloc = BlocProvider.of<AuthBloc>(event.context);
      UploadResponse? uploadResponse;
      if (state.profileImage != null) {
        uploadResponse = await StorageService.uploadFile(state.profileImage!);
      }
      User user = User(
        keyCloakID: authBloc.state.currentUser!.keyCloakID,
        username: authBloc.state.currentUser!.username,
        firstName: state.firstNameController.text,
        lastName: state.lastNameController.text,
        address: state.addressController.text,
        email: authBloc.state.currentUser!.email,
        phone: state.phone,
        whatsapp: state.whatsapp,
        country: state.countryController.text,
        city: state.cityController.text,
        bio: state.bioController.text,
        profilePictureURL: uploadResponse?.fileUrl ?? "",
        dateOfBirth: state.dobController.text,
        role: authBloc.state.activeRole!,
      );
      if (authBloc.state.activeRole == UserRole.SERVICE_PROVIDER) {
        user = user.copyWith(
            bankDetails: BankDetails(
          accountNumber: state.accountNumberController.text,
          bankName: state.bankNameController.text,
          ibanNumber: state.ibanController.text,
        ));
      }
      final response = await AuthService.completeSignUp(user);
      if (response != null) {
        authBloc.add(SetCurrentUser(response.user));
        Navigator.of(GlobalKeys.navigatorKey.currentContext!)
            .pushNamedAndRemoveUntil(Routes.home, (route) => false);
        Toast.success(
            AppLocalizations.of(GlobalKeys.navigatorKey.currentContext!)!
                .registeredSuccessfully);
        add(Reset());
      }
      emit(state.copyWith(loading: false));
    });
    on<ToggleEditMode>((event, emit) {
      emit(state.copyWith(editMode: !state.editMode));
    });
    on<SetStep1FormKey>((event, emit) {
      emit(state.copyWith(step1FormKey: event.key));
    });
    on<SetStep2FormKey>((event, emit) {
      emit(state.copyWith(step2FormKey: event.key));
    });
    on<SetStep3FormKey>((event, emit) {
      emit(state.copyWith(step3FormKey: event.key));
    });
    on<SetConfirmationFormKey>((event, emit) {
      emit(state.copyWith(confirmationFormKey: event.key));
    });
    on<ForceReload>((event, emit) {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
    on<Reset>((event, emit) {
      emit(SignUpState());
    });
    on<GetPasswordValidationStatus>((event, emit) {
      emit(state.copyWith(isPasswordValid: event.isValidate));
    });
  }
}
