part of 'password_reset_bloc.dart';

class PasswordResetState extends Equatable {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  final bool loading;
  final bool resendingOTP;
  final bool showPassword;
  final bool showConfirmPassword;
  final String otp;
  final GlobalKey<FormState>? formKey;
  final GlobalKey<FormState>? completionFormKey;
  final int? forceReload;

  PasswordResetState({
    TextEditingController? emailController,
    TextEditingController? passwordController,
    TextEditingController? confirmPasswordController,
    this.loading = false,
    this.resendingOTP = false,
    this.showPassword = false,
    this.showConfirmPassword = false,
    this.otp = '',
    this.formKey,
    this.completionFormKey,
    this.forceReload,
  }) {
    this.emailController = emailController ?? TextEditingController();
    this.passwordController = passwordController ?? TextEditingController();
    this.confirmPasswordController = confirmPasswordController ?? TextEditingController();
  }

  PasswordResetState copyWith({
    TextEditingController? emailController,
    TextEditingController? passwordController,
    TextEditingController? confirmPasswordController,
    bool? loading,
    bool? resendingOTP,
    bool? showPassword,
    bool? showConfirmPassword,
    String? otp,
    GlobalKey<FormState>? formKey,
    GlobalKey<FormState>? completionFormKey,
    int? forceReload,
  }) =>
      PasswordResetState(
        emailController: emailController ?? this.emailController,
        passwordController: passwordController ?? this.passwordController,
        confirmPasswordController: confirmPasswordController ?? this.confirmPasswordController,
        loading: loading ?? this.loading,
        resendingOTP: resendingOTP ?? this.resendingOTP,
        showPassword: showPassword ?? this.showPassword,
        showConfirmPassword: showConfirmPassword ?? this.showConfirmPassword,
        otp: otp ?? this.otp,
        formKey: formKey ?? this.formKey,
        completionFormKey: completionFormKey ?? this.completionFormKey,
        forceReload: forceReload ?? this.forceReload,
      );

  @override
  List get props => [emailController, passwordController, confirmPasswordController, loading, resendingOTP, showPassword, showConfirmPassword, otp, formKey, completionFormKey, forceReload];
}
