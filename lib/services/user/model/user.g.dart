// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: json['id'] ?? 0,
      keyCloakID: json['KeyCloakID'] ?? json['userid'] ?? '',
      idToken: json['idToken'] ?? json['id_token'] ?? '',
      username: json['Username'] ?? '',
      firstName: json['FirstName'] ?? '',
      lastName: json['LastName'] ?? '',
      address: json['Address'] ?? '',
      email: json['Email'] ?? json["email"] ?? '',
      phone: json['Phone'] ?? '',
      whatsapp: json['Whatsapp'] ?? '',
      country: json['Country'] ?? '',
      city: json['City'] ?? '',
      bio: json['Bio'] ?? '',
      paypal: json['Paypal'] ?? '',
      profilePictureURL: json['ProfilePictureURL'] ?? '',
      dateOfBirth: json['DateOfBirth'] ?? '',
      role: UserRole.values.firstWhere((element) => element.text == (json['Role'] ?? json["role"]), orElse: () => UserRole.UNKNOWN),
      status: UserStatus.values.firstWhere((element) => element.text == (json['Status']), orElse: () => UserStatus.UNKNOWN),
      bankDetails: json['bankDetails'] != null && json["bankDetails"] is List && (json["bankDetails"] as List).isNotEmpty ? BankDetails.fromJson(json["bankDetails"][0]) : null,
      provider: json['Provider'] ?? '',
      verificationCode: json['VerificationCode'],
      stripeCustomerID: json['stripeCustomerId'] ?? '',
      connectedBankAccountID: json['ConnectedBankAccountId'] ?? '',
      totalTips: json['TotalTips'] != null && json['TotalTips'] != "NaN" ? double.tryParse(json['TotalTips'].toString()) ?? 0 : 0,
      totalWithdrawal: json['TotalWithdrawal'] != null && json['TotalWithdrawal'] != "NaN" ? double.tryParse(json['TotalWithdrawal'].toString()) ?? 0 : 0,
      totalTipsGiven: json['TotalTipsGiven'] != null && json['TotalTipsGiven'] != "NaN" ? double.tryParse(json['TotalTipsGiven'].toString()) ?? 0 : 0,
      balance: json['balance'] != null && json['balance'] != "NaN" ? double.tryParse(json['balance'].toString()) ?? 0 : 0,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'KeyCloakID': instance.keyCloakID,
      'Username': instance.username,
      'FirstName': instance.firstName,
      'LastName': instance.lastName,
      'Address': instance.address,
      'Email': instance.email,
      'Phone': instance.phone,
      'Whatsapp': instance.whatsapp,
      'Country': instance.country,
      'City': instance.city,
      'Bio': instance.bio,
      'Paypal': instance.paypal,
      'ProfilePictureURL': instance.profilePictureURL,
      'DateOfBirth': instance.dateOfBirth,
      'Role': instance.role.text,
      'Status': instance.status.text,
      'bankDetails': instance.bankDetails?.toJson(),
      'Provider': instance.provider,
      'VerificationCode': instance.verificationCode,
      'stripeCustomerId': instance.stripeCustomerID,
      'ConnectedBankAccountId': instance.connectedBankAccountID,
      'TotalTips': instance.totalTips,
      'TotalWithdrawal': instance.totalWithdrawal,
      'TotalTipsGiven': instance.totalTipsGiven,
      'balance': instance.balance,
    };
