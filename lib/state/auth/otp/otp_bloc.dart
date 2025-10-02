import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'otp_event.dart';
part 'otp_state.dart';

class OTPBloc extends Bloc<OTPEvent, OTPState> {
  OTPBloc() : super(OTPState()) {
    on<FormSubmit>((event, emit) async {
      emit(state.copyWith(loading: true));
      if (state.formKey!.currentState!.validate()) {
      
      }
      emit(state.copyWith(loading: false));
    });
    on<Reset>((event, emit) {
      emit(OTPState());
    });
  }
}
