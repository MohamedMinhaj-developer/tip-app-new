part of 'otp_bloc.dart';

class OTPState extends Equatable {
  final String? email;
  late final TextEditingController otpController;
  final bool loading;
  GlobalKey<FormState>? formKey;

  OTPState({
    this.email,
    TextEditingController? otpController,
    this.loading = false,
    GlobalKey<FormState>? formKey,
  }) {
    this.otpController = otpController ?? TextEditingController();
    this.formKey = formKey ?? GlobalKey<FormState>();
  }

  OTPState copyWith({String? email, TextEditingController? otpController, bool? loading, GlobalKey<FormState>? formKey}) => OTPState(
        email: email ?? this.email,
        otpController: otpController ?? this.otpController,
        loading: loading ?? this.loading,
        formKey: formKey ?? this.formKey,
      );

  @override
  List get props => [email, otpController, loading];
}
