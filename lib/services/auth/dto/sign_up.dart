import 'package:tipapp/services/user/model/user.dart';

class SignUpResponse {
  final String accessToken;
  final String message;
  final User user;

  const SignUpResponse({
    required this.accessToken,
    required this.message,
    required this.user,
  });

  factory SignUpResponse.fromJson(Map<String, dynamic> json) => SignUpResponse(
        accessToken: json['access_token'] ?? "",
        message: json['message'] ?? "",
        user: User.fromJson(json['data']),
      );
}
