import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class Cache {
  static const storage = FlutterSecureStorage();
  static const aOptions = AndroidOptions();
  static const iOptions =
      IOSOptions(accessibility: KeychainAccessibility.first_unlock);

  static save(String key, dynamic data, {Duration? expiry}) async {
    if (data is! String) data = jsonEncode(data);
    if (expiry != null) {
      final expiryDate = DateTime.now().add(expiry);
      data = "${expiryDate.millisecondsSinceEpoch}:$data";
    } else {
      data = "0:$data";
    }
    await storage.write(
        key: key, value: data, aOptions: aOptions, iOptions: iOptions);
  }

  static Future<String?> retrieve(String key) async {
    final value =
        await storage.read(key: key, aOptions: aOptions, iOptions: iOptions);
    final parts = value?.split(":");
    if (parts != null) {
      final expiry = int.tryParse(parts.removeAt(0));
      if (expiry == 0 ||
          (expiry != null && DateTime.now().millisecondsSinceEpoch < expiry)) {
        return value!.replaceFirst("$expiry:", "");
      }
      clearKey(key);
      return null;
    }
    return null;
  }

  static Future<void> clear() async {
    await storage.deleteAll();
  }

  static clearKey(String key) async {
    await storage.delete(key: key);
  }

  static Future preserve(String key, Function() function,
      {Duration? expiry, json = false, useCache = true}) async {
    dynamic result = useCache ? await retrieve(key) : null;
    if (result != null) {
      return json ? jsonDecode(result) : result;
    }
    result = await function();
    if (result != null)
      save(key, json ? jsonEncode(result) : result, expiry: expiry);
    return result;
  }

  static Future preserveJson(String key, Function() function,
      {Duration? expiry, useCache = true}) async {
    return await preserve(key, function,
        expiry: expiry, json: true, useCache: useCache);
  }

  static Future setRememberMe(String rememeberMe) async {
    print('RememberMe///////////$rememeberMe');
    await storage.write(key: 'rememberMe', value: rememeberMe);
  }

  static Future<String?> getRememberMe() async {
    return await storage.read(key: 'rememberMe');
  }

  static Future setAuthType(String authType) async {
    await storage.write(key: 'authType', value: authType);
  }

  static Future<String?> getAuthType() async {
    return await storage.read(key: 'authType');
  }

  static Future<void> setTokenExpiryTime() async {
    DateTime expiryTime = DateTime.now().add(const Duration(hours: 7));
    await storage.write(
        key: 'tokenExpiryTime', value: expiryTime.toIso8601String());
  }

  static Future<DateTime?> getTokenExpiryTime() async {
    final String? expiryTime = await storage.read(key: 'tokenExpiryTime');

    if (expiryTime != null && expiryTime.isNotEmpty) {
      return DateTime.parse(expiryTime);
    } else {
      return null;
    }
  }

  static Future setUserRole(String userRole) async {
    await storage.write(key: 'userRole', value: userRole);
  }

  static Future<String?> getUserRole() async {
    final user = await storage.read(key: 'userRole');
    print('userinLocal////$user');

    return user;
  }

  //   // Check token validity before each operation
  // Future<bool?> isTokenExpired() async {
  //   String? expiryTimeString = await _storage.read(key: 'expiryTime');
  //   if (expiryTimeString != null) {
  //     DateTime expiryTime = DateTime.parse(expiryTimeString);
  //     return DateTime.now().isAfter(expiryTime);
  //   }
  //   return null;
  // }
}
