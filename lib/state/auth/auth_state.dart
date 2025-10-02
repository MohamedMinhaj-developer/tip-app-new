part of 'auth_bloc.dart';

enum AuthType {
  EMAIL,
  GOOGLE,
  FACEBOOK,
  APPLE,
}

class AuthState extends Equatable {
  final User? currentUser;
  final UserRole? activeRole;

  final bool isLoading;


  const AuthState({this.currentUser, this.activeRole, this.isLoading = false});

  AuthState copyWith({User? currentUser, UserRole? activeRole,bool? isLoading}) => AuthState(
        currentUser: currentUser ?? this.currentUser,
        activeRole: activeRole ?? this.activeRole,
        isLoading: isLoading?? this.isLoading
      );

  @override
  List get props => [currentUser, activeRole,isLoading];

  get user => null;
}
