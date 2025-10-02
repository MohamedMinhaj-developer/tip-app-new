part of 'rating_bloc.dart';

class RatingState extends Equatable {
  late final DataObject<RatingSummary?> summary;
  final int? forceReload;

  RatingState({DataObject<RatingSummary?>? summary, this.forceReload}) {
    this.summary = summary ?? DataObject(null);
  }

  RatingState copyWith({DataObject<RatingSummary?>? summary, int? forceReload}) =>
      RatingState(summary: summary ?? this.summary, forceReload: forceReload ?? this.forceReload);

  @override
  List get props => [summary, forceReload];
}
