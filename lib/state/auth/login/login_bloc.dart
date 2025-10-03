import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

import '../../../utils/mappers.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState()) {
    on<FormSubmit>((event, emit) async {
      final authbloc = BlocProvider.of<AuthBloc>(event.context);
      emit(state.copyWith(loading: true, attemptedType: event.type));

      try {
        if (event.type == AuthType.EMAIL) {
          if (state.formKey!.currentState!.validate()) {
            final result = await AuthService.login(
                state.emailController.text, state.passwordController.text);

            if (result != null && event.context.mounted) {
              await CacheService.setAPIAccessToken(result.accessToken);
              await CacheService.setTokenExpiryTime();
              // await CacheService.setRememberMe(
              //     state.isRememberMe ? 'true' : 'false');
              await CacheService.setRememberMe('true');
              await CacheService.setUserRole(
                  Mappers.userRoleToString(result.user.role));

              print("Result2////: ${result.user.role}");

              print("Result2////: ${result.user.role.runtimeType}");

              // await CacheService.setAuthType('EMAIL');

              authbloc.add(Authenticate(event.context, result.user));
              add(Reset());
            }
          }
        } else {
          try {
            final userCredential = await AuthBloc.getSocialUserCredential(
                event.context, event.type);
            if (userCredential?.user != null && event.context.mounted) {
              final result = await AuthService.initiateSocialLogin(
                  userCredential!.user!.email!);
              if (result != null && event.context.mounted) {
                await CacheService.setAPIAccessToken(result.accessToken);

                User? user = await AuthService.getCurrentUser(useCache: false);
                user ??= result.user;
                if (event.context.mounted) {
                  authbloc.add(Authenticate(
                      event.context, user.inflate(userCredential.user!)));
                }
              }
            }
          } catch (e, stackTrace) {
            print('Google Sign/////////// $e $stackTrace');
          }
        }
        emit(state.copyWith(loading: false));
      } catch (e) {}
    });
    on<ToggleShowPassword>((event, emit) {
      emit(state.copyWith(showPassword: !state.showPassword));
    });
    on<SetFormKey>((event, emit) {
      emit(state.copyWith(formKey: event.key));
    });
    on<Reset>((event, emit) {
      emit(LoginState());
    });
    on<ToggleRememberMeEvent>((event, emit) {
      emit(state.copyWith(isRememberMe: true));
    });
  }
}
