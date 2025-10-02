part of 'rating_bloc.dart';

abstract class RatingEvent extends Equatable {
  const RatingEvent();

  @override
  List<Object?> get props => [];
}

class FetchRatingSummary extends RatingEvent {
  BuildContext context;
  late final bool useLoader;
  FetchRatingSummary(this.context, {bool? useLoader}) {
    this.useLoader = useLoader ?? true;
  }
}

class ForceReload extends RatingEvent {}
