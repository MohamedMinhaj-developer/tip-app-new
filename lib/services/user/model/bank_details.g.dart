// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BankDetails _$BankDetailsFromJson(Map<String, dynamic> json) => BankDetails(
      id: json['id'] ?? 0,
      bankName: json['bankName'] ?? '',
      accountName: json['accountName'] ?? '',
      accountNumber: json['accountNumber'] ?? '',
      ibanNumber: json['ibanNumber'] ?? '',
      paypalEmail: json['paypalEmail'] ?? '',
      connectedAccountId: json['connectedAccountId'] ?? '',
      stripeBankAccountId: json['stripeBankAccountId'] ?? '',
    );

Map<String, dynamic> _$BankDetailsToJson(BankDetails instance) => <String, dynamic>{
      'id': instance.id,
      'bankName': instance.bankName,
      'accountName': instance.accountName,
      'accountNumber': instance.accountNumber,
      'ibanNumber': instance.ibanNumber,
      'paypalEmail': instance.paypalEmail,
      'connectedAccountId': instance.connectedAccountId,
      'stripeBankAccountId': instance.stripeBankAccountId,
    };
