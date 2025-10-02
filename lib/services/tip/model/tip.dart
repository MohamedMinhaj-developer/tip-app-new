import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tipapp/services/user/model/user.dart';

part 'tip.g.dart';

@JsonSerializable()
class Tip extends Equatable {
  final int id;
  final String tipperID;
  final User? tipper;
  final String serviceProviderID;
  final User? serviceProvider;
  final double amount;
  final DateTime date;
  final String review;
  final int rating;
  final String comment;
  final bool isHidden;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? reviewImageUrl;

  const Tip({
    required this.id,
    required this.tipperID,
    required this.tipper,
    required this.serviceProviderID,
    required this.serviceProvider,
    required this.amount,
    required this.date,
    required this.review,
    required this.rating,
    required this.comment,
    required this.isHidden,
    required this.createdAt,
    required this.updatedAt,
    this.reviewImageUrl,
  });

  factory Tip.fromJson(Map<String, dynamic> json) => _$TipFromJson(json);

  Map<String, dynamic> toJson() => _$TipToJson(this);

  Tip copyWith({
    int? id,
    String? tipperID,
    User? tipper,
    String? serviceProviderID,
    User? serviceProvider,
    double? amount,
    DateTime? date,
    String? review,
    int? rating,
    String? comment,
    bool? isHidden,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? reviewImageUrl,
  }) =>
      Tip(
        id: id ?? this.id,
        tipperID: tipperID ?? this.tipperID,
        tipper: tipper ?? this.tipper,
        serviceProviderID: serviceProviderID ?? this.serviceProviderID,
        serviceProvider: serviceProvider ?? this.serviceProvider,
        amount: amount ?? this.amount,
        date: date ?? this.date,
        review: review ?? this.review,
        rating: rating ?? this.rating,
        comment: comment ?? this.comment,
        isHidden: isHidden ?? this.isHidden,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        reviewImageUrl: reviewImageUrl ?? this.reviewImageUrl,
      );

  @override
  List<Object?> get props => [
        id,
        tipperID,
        tipper,
        serviceProviderID,
        serviceProvider,
        amount,
        date,
        review,
        rating,
        comment,
        reviewImageUrl,
      ];
}
