import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/user/model/user.dart';

import '../../utils/mappers.dart';
import '../core/cache.service.dart';

export "model/user.dart";

class UserService {
  static Future<User?> getUserByID(String id, {bool silent = false}) async {
    Map<String, dynamic> options = {};
    if (silent) {
      options["toast"] = false;
      options["returnError"] = true;
    }
    final response = await http.get("/user-details/keycloak/$id", options: options);
    if (response != null) {
      if (silent && response is String) {
        throw response;
      }
      return User.fromJson(response["data"]);
    }
    return null;
  }

  static Future<User?> updateCurrentUserProfile(User user) async {
    final response = await http.patch("/user-details", payload: {
      "FirstName": user.firstName,
      "LastName": user.lastName,
      "Address": user.address,
      "Country": user.country,
      "City": user.city,
      "Bio": user.bio,
      "DateOfBirth": user.dateOfBirth,
      "Phone": user.phone,
      "Whatsapp": user.whatsapp,
      "ProfilePictureURL": user.profilePictureURL,
      "accountNumber": user.bankDetails?.accountNumber,
      "bankName": user.bankDetails?.bankName,
      "ibanNumber": user.bankDetails?.ibanNumber,
      "Paypal": user.paypal,
    });
    return response != null ? User.fromJson(response["data"]) : null;
  }

  static Future<User?> updateCurrentUserRole(UserRole role) async {
    final response = await http.patch("/user-details", payload: {"Role": role.text});

    return response != null ? User.fromJson(response["data"]) : null;
  }
}
