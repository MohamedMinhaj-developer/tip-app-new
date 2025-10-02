import 'package:tipapp/utils/cache.dart';

class CacheService {
  static const String _fcmToken = "fcm-token";
  static const String _apiAccessToken = "api-access-token";
  static const String _currentRole = "current-role-tag";
  static const String authUserKey = "auth-user";

  static Future setFCMToken(String token) {
    return Cache.save(_fcmToken, token);
  }

  static Future<String?> getFCMToken() {
    return Cache.retrieve(_fcmToken);
  }

  static Future setAPIAccessToken(String token) {
    return Cache.save(_apiAccessToken, token);
  }

  static Future<String?> getAPIAccessToken() {
    return Cache.retrieve(_apiAccessToken);
  }

  static Future setAuthUser(Map<String, dynamic> user) {
    return Cache.save(authUserKey, user);
  }

  static Future setCurrentRole(String role) {
    return Cache.save(_currentRole, role);
  }

  static Future<String?> getCurrentRole() {
    return Cache.retrieve(_currentRole);
  }

  static Future setRememberMe(String rememeberMe) {
    return Cache.setRememberMe(rememeberMe);
  }

  static Future<String?> getRememberMe() {
    return Cache.getRememberMe();
  }

  static Future setAuthType(String authType) {
    return Cache.setAuthType(authType);
  }

  static Future<String?> getAuthType() {
    return Cache.getAuthType();
  }

  static Future setTokenExpiryTime() {
    return Cache.setTokenExpiryTime();
  }

  static Future<DateTime?> getTokenExpiryTime() {
    return Cache.getTokenExpiryTime();
  }

  static Future setUserRole(String userRole) {
    return Cache.setUserRole(userRole);
  }

  static Future<String?> getUserRole() {
    return Cache.getUserRole();
  }
}
