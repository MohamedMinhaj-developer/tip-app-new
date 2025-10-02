// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Invoice _$InvoiceFromJson(Map<String, dynamic> json) => Invoice(
      id: json['InvoiceID'] ?? 0,
      userId: json['UserID'] ?? '',
      paymentMethod: json['PaymentMethod'] ?? '',
      totalAmount: json['TotalAmount'] != null ? double.parse(json['TotalAmount']) : 0,
      status: json['Status'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );

Map<String, dynamic> _$InvoiceToJson(Invoice instance) => <String, dynamic>{
      'InvoiceID': instance.id,
      'UserID': instance.userId,
      'PaymentMethod': instance.paymentMethod,
      'TotalAmount': instance.totalAmount,
      'Status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
