part of 'tip_bloc.dart';

abstract class TipEvent extends Equatable {
  const TipEvent();

  @override
  List<Object?> get props => [];
}

class SetScannedUserKeycloakId extends TipEvent {
  final String keycloakId;
  const SetScannedUserKeycloakId(this.keycloakId);
}

class SetRating extends TipEvent {
  final double rating;
  const SetRating(this.rating);
}

class SetTipAmount extends TipEvent {
  final double tipAmount;
  const SetTipAmount(this.tipAmount);
}

class OnPlusTipAmount extends TipEvent {}

class OnMinusTipAmount extends TipEvent {}

class OnSubmit extends TipEvent {
  final BuildContext context;
  const OnSubmit(this.context);
}

class OnSkip extends TipEvent {
  final BuildContext context;
  const OnSkip(this.context);
}

class FetchServiceProviderTips extends TipEvent {
  final int? page;
  const FetchServiceProviderTips({this.page});
}

class FetchTipperTips extends TipEvent {
  final int? page;
  const FetchTipperTips({this.page});
}

class AttachImage extends TipEvent {
  final String imagePath;
  const AttachImage(this.imagePath);
}

class SetReviewText extends TipEvent {
  final String reviewText;
  const SetReviewText(this.reviewText);
}

class RemoveImageEvent extends TipEvent {
  @override
  List<Object> get props => [];
}

class SetReview extends TipEvent {
  final String review;

  SetReview(this.review);

  @override
  List<Object> get props => [review];
}

class UploadReviewImage extends TipEvent {
  final File image;

  UploadReviewImage(this.image);
}

class RemoveReviewImage extends TipEvent {}

class OnNextButtonPressed extends TipEvent {
  final BuildContext context;

  OnNextButtonPressed({required this.context});
}

class ResetTipInputs extends TipEvent {}

class ForceReload extends TipEvent {}

class Reset extends TipEvent {}

class UpdateReviewText extends TipEvent {
  final String text;
  const UpdateReviewText(this.text);
}
