// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tip.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Tip _$TipFromJson(Map<String, dynamic> json) => Tip(
      id: json['TipId'] ?? 0,
      tipperID: json['TipperID'] ?? '',
      tipper: json['tipper'] != null ? User.fromJson(json['tipper']) : null,
      serviceProviderID: json['ServiceProviderID'] ?? '',
      serviceProvider: json['serviceProvider'] != null
          ? User.fromJson(json['serviceProvider'])
          : null,
      amount:
          json['Amount'] != null ? double.parse(json['Amount'].toString()) : 0,
      date: DateTime.parse(json['TipDate']),
      review: json['Review'] ?? '',
      rating: json['Rating'] ?? 0,
      comment: json['Comment'] ?? '',
      isHidden: json['IsHidden'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      reviewImageUrl: json['FeedBackPictureURL'],
    );

Map<String, dynamic> _$TipToJson(Tip instance) => <String, dynamic>{
      'TipId': instance.id,
      'TipperID': instance.tipperID,
      'ServiceProviderID': instance.serviceProviderID,
      'Amount': instance.amount,
      'TipDate': instance.date.toIso8601String(),
      'Review': instance.review,
      'Rating': instance.rating,
      'Comment': instance.comment,
      'IsHidden': instance.isHidden,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'FeedBackPictureURL': instance.reviewImageUrl,
    };
