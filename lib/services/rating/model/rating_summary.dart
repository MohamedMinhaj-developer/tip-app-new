import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tipapp/services/rating/model/rating_distribution.dart';

part 'rating_summary.g.dart';

@JsonSerializable()
class RatingSummary extends Equatable {
  final double overallRating;
  final int totalRatings;
  final List<RatingDistribution> ratingDistributions;

  const RatingSummary({
    required this.overallRating,
    required this.totalRatings,
    required this.ratingDistributions,
  });

  factory RatingSummary.fromJson(Map<String, dynamic> json) => _$RatingSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$RatingSummaryToJson(this);

  RatingSummary copyWith({
    double? overallRating,
    int? totalRatings,
    List<RatingDistribution>? ratingDistributions,
  }) =>
      RatingSummary(
        overallRating: overallRating ?? this.overallRating,
        totalRatings: totalRatings ?? this.totalRatings,
        ratingDistributions: ratingDistributions ?? this.ratingDistributions,
      );

  @override
  List<Object?> get props => [
        overallRating,
        totalRatings,
        ratingDistributions,
      ];
}
