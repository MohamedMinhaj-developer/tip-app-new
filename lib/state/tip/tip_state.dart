part of 'tip_bloc.dart';

class TipState extends Equatable {
  final String? scannedUserKeycloakId;
  final int? forceReload;
  final DataObject<User?> scannedUser;
  final bool isSubmitting;
  final double rating;
  final double tipAmount;
  final TextEditingController reviewController;
  final PagingController<int, Tip> serviceProviderTipPagingController;
  final PagingController<int, Tip> tipperTipPagingController;
  final String reviewText;
  final bool editMode;
  final File? reviewImage;
  final String? reviewImageUrl;

  TipState({
    this.scannedUserKeycloakId,
    this.forceReload,
    DataObject<User?>? scannedUser,
    this.isSubmitting = false,
    this.rating = 0,
    this.tipAmount = 0,
    TextEditingController? reviewController,
    PagingController<int, Tip>? serviceProviderTipPagingController,
    PagingController<int, Tip>? tipperTipPagingController,
    this.reviewText = '',
    this.reviewImage,
    this.editMode = true,
    this.reviewImageUrl,


  })  : scannedUser = scannedUser ?? DataObject<User?>(null),
        reviewController = reviewController ?? TextEditingController(),
        serviceProviderTipPagingController =
            serviceProviderTipPagingController ?? PagingController(firstPageKey: 1),
        tipperTipPagingController =
            tipperTipPagingController ?? PagingController(firstPageKey: 1);

  TipState copyWith({
    String? scannedUserKeycloakId,
    int? forceReload,
    DataObject<User?>? scannedUser,
    bool? isSubmitting,
    double? rating,
    double? tipAmount,
    TextEditingController? reviewController,
    PagingController<int, Tip>? serviceProviderTipPagingController,
    PagingController<int, Tip>? tipperTipPagingController,
    String? reviewText,
    File? reviewImage,
    bool? editMode,
    String? reviewImageUrl,
  }) {
    return TipState(
      scannedUserKeycloakId: scannedUserKeycloakId ?? this.scannedUserKeycloakId,
      forceReload: forceReload ?? this.forceReload,
      scannedUser: scannedUser ?? this.scannedUser,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      rating: rating ?? this.rating,
      tipAmount: tipAmount ?? this.tipAmount,
      reviewController: reviewController ?? this.reviewController,
      serviceProviderTipPagingController:
      serviceProviderTipPagingController ?? this.serviceProviderTipPagingController,
      tipperTipPagingController:
      tipperTipPagingController ?? this.tipperTipPagingController,
      reviewText: reviewText ?? this.reviewText,
      reviewImage: reviewImage ?? this.reviewImage,
      editMode: editMode ?? this.editMode,
      reviewImageUrl: reviewImageUrl ?? this.reviewImageUrl,
    );
  }

  @override
  List<Object?> get props => [
    scannedUserKeycloakId,
    forceReload,
    scannedUser,
    isSubmitting,
    rating,
    tipAmount,
    reviewController,
    serviceProviderTipPagingController,
    tipperTipPagingController,
    reviewText,
    reviewImage,
    editMode,
    reviewImageUrl
  ];
}
