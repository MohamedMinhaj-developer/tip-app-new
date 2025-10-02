import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rating_distribution.g.dart';

@JsonSerializable()
class RatingDistribution extends Equatable {
  final int rating;
  final double percentage;

  const RatingDistribution({
    required this.rating,
    required this.percentage,
  });

  factory RatingDistribution.fromJson(Map<String, dynamic> json) => _$RatingDistributionFromJson(json);

  Map<String, dynamic> toJson() => _$RatingDistributionToJson(this);

  RatingDistribution copyWith({
    int? rating,
    double? percentage,
  }) =>
      RatingDistribution(
        rating: rating ?? this.rating,
        percentage: percentage ?? this.percentage,
      );

  @override
  List<Object?> get props => [
        rating,
        percentage,
      ];
}
