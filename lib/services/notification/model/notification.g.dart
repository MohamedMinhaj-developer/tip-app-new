// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationItem _$NotificationFromJson(Map<String, dynamic> json) => NotificationItem(
      id: json['NotificationID'] ?? 0,
      userID: json['UserID'] ?? '',
      tipperID: json['TipperID'],
      title: json['Title'] ?? '',
      message: json['Message'] ?? '',
      date: json['NotificationDate'] != null ? DateTime.parse(json['NotificationDate']) : null,
      isRead: json['IsRead'] ?? false,
      tipperProfilePictureUrl: json['TipperProfilePictureUrl'] ?? '',
      richText: json['RichText'],
      userType: json['UserType'],
      type: json['NotificationType'],
      sentAt: json['sentAt'] != null ? DateTime.parse(json['sentAt']) : null,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
    );

Map<String, dynamic> _$NotificationToJson(NotificationItem instance) => <String, dynamic>{
      'NotificationID': instance.id,
      'UserID': instance.userID,
      'TipperID': instance.tipperID,
      'Title': instance.title,
      'Message': instance.message,
      'NotificationDate': instance.date?.toIso8601String(),
      'IsRead': instance.isRead,
      'TipperProfilePictureUrl': instance.tipperProfilePictureUrl,
      'RichText': instance.richText,
      'UserType': instance.userType,
      'NotificationType': instance.type,
      'sentAt': instance.sentAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };
