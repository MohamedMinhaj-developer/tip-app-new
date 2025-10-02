// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_distribution.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RatingDistribution _$RatingDistributionFromJson(Map<String, dynamic> json) => RatingDistribution(
      rating: json['rating'] as int,
      percentage: json['percentage'] != null && json['percentage'] != "NaN" ? double.tryParse(json['percentage'].toString()) ?? 0 : 0,
    );

Map<String, dynamic> _$RatingDistributionToJson(RatingDistribution instance) => <String, dynamic>{
      'rating': instance.rating,
      'percentage': instance.percentage,
    };
