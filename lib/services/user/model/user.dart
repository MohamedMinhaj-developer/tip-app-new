import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:intl/intl.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tipapp/services/user/model/bank_details.dart';

import 'user_role.dart';

export 'user_role.dart';

part 'user.g.dart';

enum UserStatus {
  ACTIVE("active"),
  INACTIVE("inactive"),
  UNKNOWN("unknown");

  const UserStatus(this.text);

  final String text;
}

@JsonSerializable()
class User extends Equatable {
  final int id;
  final String keyCloakID;
  final String idToken;
  final String username;
  final String firstName;
  final String lastName;
  final String address;
  final String email;
  final String phone;
  final String whatsapp;
  final String country;
  final String city;
  final String bio;
  final String paypal;
  final String profilePictureURL;
  final String dateOfBirth;
  final UserRole role;
  final UserStatus status;
  final BankDetails? bankDetails;
  final String provider;
  final String? verificationCode;
  final String stripeCustomerID;
  final String connectedBankAccountID;
  final double totalTips;
  final double totalWithdrawal;
  final double totalTipsGiven;
  final double balance;

  const User({
    this.id = 0,
    required this.keyCloakID,
    this.idToken = "",
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.address,
    this.email = "",
    required this.phone,
    required this.whatsapp,
    required this.country,
    required this.city,
    this.bio = "",
    this.paypal = "",
    this.profilePictureURL = "",
    this.dateOfBirth = "",
    this.role = UserRole.UNKNOWN,
    this.status = UserStatus.UNKNOWN,
    this.bankDetails,
    this.provider = "keycloak",
    this.verificationCode,
    this.stripeCustomerID = "",
    this.connectedBankAccountID = "",
    this.totalTips = 0,
    this.totalWithdrawal = 0,
    this.totalTipsGiven = 0,
    this.balance = 0,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);

  User copyWith({
    int? id,
    String? keyCloakID,
    String? idToken,
    String? username,
    String? firstName,
    String? lastName,
    String? address,
    String? email,
    String? phone,
    String? whatsapp,
    String? country,
    String? city,
    String? bio,
    String? paypal,
    String? profilePictureURL,
    String? dateOfBirth,
    UserRole? role,
    UserStatus? status,
    BankDetails? bankDetails,
    String? provider,
    String? verificationCode,
    String? stripeCustomerID,
    String? connectedBankAccountID,
    double? totalTips,
    double? totalWithdrawal,
    double? totalTipsGiven,
    double? balance,
  }) =>
      User(
        id: id ?? this.id,
        keyCloakID: keyCloakID ?? this.keyCloakID,
        idToken: idToken ?? this.idToken,
        username: username ?? this.username,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        address: address ?? this.address,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        whatsapp: whatsapp ?? this.whatsapp,
        country: country ?? this.country,
        city: city ?? this.city,
        bio: bio ?? this.bio,
        paypal: paypal ?? this.paypal,
        profilePictureURL: profilePictureURL ?? this.profilePictureURL,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        role: role ?? this.role,
        status: status ?? this.status,
        bankDetails: bankDetails ?? this.bankDetails,
        provider: provider ?? this.provider,
        verificationCode: verificationCode ?? this.verificationCode,
        stripeCustomerID: stripeCustomerID ?? this.stripeCustomerID,
        connectedBankAccountID: connectedBankAccountID ?? this.connectedBankAccountID,
        totalTips: totalTips ?? this.totalTips,
        totalWithdrawal: totalWithdrawal ?? this.totalWithdrawal,
        totalTipsGiven: totalTipsGiven ?? this.totalTipsGiven,
        balance: balance ?? this.balance,
      );

  /// Used to check if the user entity is complete and not at an intermediate state
  bool absolute() {
    return role != UserRole.NOT_REGISTERED && role != UserRole.UNKNOWN;
  }

  int? age() {
    if (dateOfBirth.isEmpty) {
      return null;
    }
    DateTime birthDate = DateFormat('yyyy-MM-dd').parse(dateOfBirth);
    DateTime currentDate = DateTime.now();
    int age = currentDate.year - birthDate.year;
    if (currentDate.month < birthDate.month || (currentDate.month == birthDate.month && currentDate.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  String fullName() {
    String result = firstName;
    if (lastName.isNotEmpty) {
      result += " $lastName";
    }
    return result;
  }

  User inflate(firebase.User user) {
    return copyWith(
      profilePictureURL: profilePictureURL.isEmpty ? user.photoURL ?? "" : profilePictureURL,
      firstName: firstName.isEmpty ? user.displayName?.split(" ").first ?? "" : firstName,
      lastName: lastName.isEmpty ? user.displayName?.split(" ").last ?? "" : lastName,
      phone: phone.isEmpty ? user.phoneNumber ?? "" : phone,
      email: email.isEmpty ? user.email ?? "" : email,
    );
  }

  @override
  List<Object?> get props => [
        id,
        keyCloakID,
        username,
        firstName,
        lastName,
        address,
        email,
        phone,
        whatsapp,
        country,
        city,
        bio,
        paypal,
        profilePictureURL,
        dateOfBirth,
        role,
        status,
        bankDetails,
        provider,
        verificationCode,
        stripeCustomerID,
        connectedBankAccountID,
        totalTips,
        totalWithdrawal,
        totalTipsGiven,
        balance,
      ];
}
