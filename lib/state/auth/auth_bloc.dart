import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/apple.service.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/services/core/facebook.service.dart';
import 'package:tipapp/services/core/google.service.dart';
import 'package:tipapp/services/notification/notification.service.dart';
import 'package:tipapp/services/user/model/user.dart';
import 'package:tipapp/state/main.dart';
import 'package:tipapp/utils/utils.dart';

import '../../utils/mappers.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState()) {
    on<Authenticate>((event, emit) {
      if (!event.context.mounted) return;
      CacheService.setAuthUser(event.user.toJson());
      NotificationService.registerDevice(event.user.keyCloakID);
      emit(state.copyWith(currentUser: event.user));
      if (event.user.role == UserRole.BOTH ||
          event.user.role == UserRole.NOT_REGISTERED ||
          event.user.role == UserRole.UNKNOWN) {
        Navigator.pushNamed(event.context, Routes.roleSelection);
        if (event.user.role != UserRole.BOTH && !event.isSignUp) {
          Toast.error(AppLocalizations.of(event.context)!
              .pleaseCompleteYourRegistration);
        }
      } else {
        add(SetActiveRole(event.user.role));
        Navigator.pushNamedAndRemoveUntil(
            event.context, Routes.home, (route) => false);
      }
      if (event.isSignUp && event.user.absolute()) {
        Toast.info(AppLocalizations.of(GlobalKeys.navigatorKey.currentContext!)!
            .youAlreadyHaveAnAccount);
      }
    });

    on<DeleteAccount>((event, emit) async {
      final response = await AuthService.deleteAccount();
      if (response) {
        Cache.clear();
        GoogleService.logout();
        FacebookService.logout();
        firebase.FirebaseAuth.instance.signOut();
        resetStates(event.context);
        Navigator.pushReplacementNamed(event.context, Routes.login);
        Toast.success(
            AppLocalizations.of(event.context)!.accountDeletedSuccessfully);
      } else {
        Toast.error(AppLocalizations.of(event.context)!.accountDeletionFailed);
      }
    });

    on<SetCurrentUser>((event, emit) {
      CacheService.setAuthUser(event.user.toJson());
      emit(state.copyWith(currentUser: event.user));
    });
    on<SetActiveRole>((event, emit) {
      emit(state.copyWith(activeRole: event.role));
    });
    on<RefreshUser>((event, emit) async {
      final user = await AuthService.getCurrentUser(useCache: false);
      if (user != null && event.context.mounted) {
        emit(state.copyWith(currentUser: user));
      }
    });
    on<Logout>((event, emit) {
      Cache.clear();
      GoogleService.logout();
      FacebookService.logout();
      firebase.FirebaseAuth.instance.signOut();
      resetStates(event.context);
      if (event.navigate) {
        Navigator.pushReplacementNamed(event.context, Routes.login);
      }
    });
    on<Reset>((event, emit) async {
      emit(const AuthState());
    });

    on<NavigateRoleScreen>((event, emit) {
      if (event.role == UserRole.BOTH ||
          event.role == UserRole.NOT_REGISTERED ||
          event.role == UserRole.UNKNOWN) {
        Navigator.pushNamed(event.context, Routes.roleSelection);
        // // if (event.user.role != UserRole.BOTH && !event.isSignUp) {
        // //   Toast.error(AppLocalizations.of(event.context)!
        // //       .pleaseCompleteYourRegistration);
        // }
      } else {
        add(SetActiveRole(event.role));
        Navigator.pushNamedAndRemoveUntil(
            event.context, Routes.home, (route) => false);
      }
    });

    on<GetUserRoleFromLS>((event, emit) async {
      // from Local Storage

      emit(state.copyWith(isLoading: true));

      final userRole = await CacheService.getUserRole();

      print('checkUSeRRole 0/////$userRole');

      add(SetActiveRole(Mappers.stringToUserRole(userRole ?? '')));

      Future.delayed(const Duration(seconds: 2));
      emit(state.copyWith(isLoading: false));
    });
  }

  static Future<firebase.UserCredential?> getSocialUserCredential(
      BuildContext context, AuthType attemptedAuthType) async {
    firebase.AuthCredential? credential;
    if (attemptedAuthType == AuthType.APPLE) {
      credential = await AppleService.login();
    } else if (attemptedAuthType == AuthType.GOOGLE) {
      credential = await GoogleService.login();
    } else if (attemptedAuthType == AuthType.FACEBOOK) {
      credential = await FacebookService.login();
    }
    if (credential != null && context.mounted) {
      return firebase.FirebaseAuth.instance.signInWithCredential(credential);
    }
    return null;
  }
}
