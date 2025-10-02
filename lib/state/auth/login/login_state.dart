part of 'login_bloc.dart';

class LoginState extends Equatable {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  final bool showPassword;
  final bool loading;
  final AuthType? attemptedType;
  final GlobalKey<FormState>? formKey;
  final bool isRememberMe;

  LoginState(
      {TextEditingController? emailController,
      TextEditingController? passwordController,
      this.showPassword = false,
      this.loading = false,
      this.attemptedType,
      this.formKey,
      this.isRememberMe = false}) {
    this.emailController = emailController ?? TextEditingController();
    this.passwordController = passwordController ?? TextEditingController();
  }

  LoginState copyWith(
          {TextEditingController? emailController,
          TextEditingController? passwordController,
          bool? showPassword,
          bool? loading,
          AuthType? attemptedType,
          GlobalKey<FormState>? formKey,
          bool? isRememberMe}) =>
      LoginState(
          emailController: emailController ?? this.emailController,
          passwordController: passwordController ?? this.passwordController,
          showPassword: showPassword ?? this.showPassword,
          loading: loading ?? this.loading,
          attemptedType: attemptedType ?? this.attemptedType,
          formKey: formKey ?? this.formKey,
          isRememberMe: isRememberMe ?? this.isRememberMe);

  @override
  List get props => [
        emailController,
        passwordController,
        showPassword,
        loading,
        attemptedType,
        formKey,
        isRememberMe
      ];
}
