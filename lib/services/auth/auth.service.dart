import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:tipapp/services/auth/dto/login.dart';
import 'package:tipapp/services/auth/dto/sign_up.dart';
import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/services/user/model/user.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/utils/cache.dart';

import '../../utils/mappers.dart';

class AuthService {
  static Future<User?> getCurrentUser({bool useCache = true}) async {
    try {
      final result = await Cache.preserveJson(
        CacheService.authUserKey,
        () async => http.get("/user-details/me",
            options: {"toast": false}).then((response) => response?["data"]),
        expiry: const Duration(minutes: 5),
        useCache: useCache,
      );
      if (result == null) return null;
      return User.fromJson(result);
    } catch (e, stackTrace) {
      print('getCurrentUserError///////////////$stackTrace');
    }
  }

  static Future<LoginResponse?> login(String email, String password) async {
    try {
      print('result/////////////$email');
      print('result/////////////$password');

      final response = await http
          .post("/auth/login", payload: {'email': email, 'password': password});
      print('result///////////// response$response');

      return response != null ? LoginResponse.fromJson(response) : null;
    } catch (e) {
      print('result/////////////$e');
    }
  }

  static Future<SignUpResponse?> initiateSocialLogin(String email) async {
    final response =
        await http.post("/auth/sign-up-mobile", payload: {'email': email});
    if (response == null) return null;
    response["access_token"] = response["data"]?["id_token"];
    return SignUpResponse.fromJson(response);
  }

  static Future<SignUpResponse?> initiateSignUp(
      String email, String password) async {
    final response = await http
        .post("/auth/sign-up", payload: {'email': email, 'password': password});
    return response != null ? SignUpResponse.fromJson(response) : null;
  }

  static Future<SignUpResponse?> completeSignUp(User user) async {
    Map<String, dynamic> payload = {
      'KeyCloakID': user.keyCloakID,
      'Username': user.username,
      'FirstName': user.firstName,
      'LastName': user.lastName,
      'Address': user.address,
      'Email': user.email,
      'Phone': user.phone,
      'Whatsapp': user.whatsapp,
      'Country': user.country,
      'City': user.city,
      'Bio': user.bio,
      'ProfilePictureURL': user.profilePictureURL,
      'DateOfBirth': user.dateOfBirth,
      'Role': user.role.text,
    };
    if (user.role == UserRole.SERVICE_PROVIDER && user.bankDetails != null) {
      payload.addAll(user.bankDetails!.toJson());
    }
    final response = await http.post("/user-details", payload: payload);
    return response != null ? SignUpResponse.fromJson(response) : null;
  }

  static Future forgotPassword(String email) {
    return http.post("/auth/forgot-password", payload: {'email': email});
  }

  static Future verifyOTP(String email, String otp) {
    return http.post("/auth/verify-otp", payload: {'email': email, 'otp': otp});
  }

  static Future resetPassword(String email, String otp, String password) {
    return http.post("/auth/reset-password",
        payload: {'email': email, 'newPassword': password, 'otp': otp});
  }

  static Future<bool> deleteAccount() async {
    final response = await http.delete("/auth/user");
    return response != null;
  }

  static Future<bool> checkTokenExpired() async {
    DateTime? expiryTime = await CacheService.getTokenExpiryTime();
    if (expiryTime != null) {
      bool isExpired = DateTime.now().isAfter(expiryTime);
      if (isExpired) {
        await Cache.clear();

        return true;
      } else {
        return false;
      }
    }
    return true;
  }

  static Future<bool> isSessionValid() async {
    final isTokenExpired = await checkTokenExpired();
    final isCurrentuser = await _checkSignInStatus();

    // final userRole = await CacheService.getUserRole();
    // authBloc.add(SetActiveRole(Mappers.stringToUserRole(userRole ?? '')));
    await Future.delayed(const Duration(seconds: 2)); // simulate delay

    return !isTokenExpired || isCurrentuser;
  }

  static Future<bool> _checkSignInStatus() async {
    final user = firebase.FirebaseAuth.instance.currentUser;
    return user != null;
  }
}
