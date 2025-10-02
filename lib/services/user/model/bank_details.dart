import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bank_details.g.dart';

@JsonSerializable()
class BankDetails extends Equatable {
  final int id;
  final String accountNumber;
  final String accountName;
  final String bankName;
  final String ibanNumber;
  final String paypalEmail;
  final String connectedAccountId;
  final String stripeBankAccountId;

  const BankDetails({
    this.id = 0,
    this.accountName = "",
    required this.accountNumber,
    required this.bankName,
    required this.ibanNumber,
    this.paypalEmail = "",
    this.connectedAccountId = "",
    this.stripeBankAccountId = "",
  });

  factory BankDetails.fromJson(Map<String, dynamic> json) => _$BankDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$BankDetailsToJson(this);

  BankDetails copyWith({
    int? id,
    String? accountNumber,
    String? accountName,
    String? bankName,
    String? ibanNumber,
    String? paypalEmail,
    String? connectedAccountId,
    String? stripeBankAccountId,
  }) =>
      BankDetails(
        id: id ?? this.id,
        accountNumber: accountNumber ?? this.accountNumber,
        accountName: accountName ?? this.accountName,
        bankName: bankName ?? this.bankName,
        ibanNumber: ibanNumber ?? this.ibanNumber,
        paypalEmail: paypalEmail ?? this.paypalEmail,
        connectedAccountId: connectedAccountId ?? this.connectedAccountId,
        stripeBankAccountId: stripeBankAccountId ?? this.stripeBankAccountId,
      );

  @override
  List<Object?> get props => [
        id,
        accountNumber,
        accountName,
        bankName,
        ibanNumber,
        paypalEmail,
        connectedAccountId,
        stripeBankAccountId,
      ];
}
