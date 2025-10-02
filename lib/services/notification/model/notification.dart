import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification.g.dart';

@JsonSerializable()
class NotificationItem extends Equatable {
  final int id;
  final String userID;
  final String? tipperID;
  final String title;
  final String message;
  final DateTime? date;
  bool isRead;
  final String tipperProfilePictureUrl;
  final String? richText;
  final String? userType;
  final String? type;
  final DateTime? sentAt;
  final DateTime createdAt;

  NotificationItem({
    required this.id,
    required this.userID,
    this.tipperID,
    required this.title,
    required this.message,
    this.date,
    required this.isRead,
    required this.tipperProfilePictureUrl,
    this.richText,
    this.userType,
    this.type,
    this.sentAt,
    required this.createdAt,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) => _$NotificationFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationToJson(this);

  void markAsRead() {
    isRead = true;
  }

  NotificationItem copyWith({
    int? id,
    String? userID,
    String? tipperID,
    String? title,
    String? message,
    DateTime? date,
    bool? isRead,
    String? tipperProfilePictureUrl,
    String? richText,
    String? userType,
    String? type,
    DateTime? sentAt,
    DateTime? createdAt,
  }) =>
      NotificationItem(
        id: id ?? this.id,
        userID: userID ?? this.userID,
        tipperID: tipperID ?? this.tipperID,
        title: title ?? this.title,
        message: message ?? this.message,
        date: date ?? this.date,
        isRead: isRead ?? this.isRead,
        tipperProfilePictureUrl: tipperProfilePictureUrl ?? this.tipperProfilePictureUrl,
        richText: richText ?? this.richText,
        userType: userType ?? this.userType,
        type: type ?? this.type,
        sentAt: sentAt ?? this.sentAt,
        createdAt: createdAt ?? this.createdAt,
      );

  @override
  List<Object?> get props => [
        id,
        userID,
        tipperID,
        title,
        message,
        date,
        isRead,
        tipperProfilePictureUrl,
        richText,
        userType,
        type,
        sentAt,
        createdAt,
      ];
}
