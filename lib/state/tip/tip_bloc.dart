import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:optional/optional_internal.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/services/tip/tip.service.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/types/server_data.dart';
import 'package:tipapp/utils/utils.dart';

import '../../screens/tips/give_tip.dart';
import '../../services/storage/storage.service.dart';

part 'tip_event.dart';
part 'tip_state.dart';

class TipBloc extends Bloc<TipEvent, TipState> {
  TipBloc() : super(TipState()) {
    initializeListeners() {
      state.serviceProviderTipPagingController
          .addPageRequestListener((pageKey) {
        add(FetchServiceProviderTips(page: pageKey));
      });
      state.tipperTipPagingController.addPageRequestListener((pageKey) {
        add(FetchTipperTips(page: pageKey));
      });
    }

    initializeListeners();
    on<SetScannedUserKeycloakId>((event, emit) async {
      emit(state.copyWith(scannedUserKeycloakId: event.keycloakId));
      emit(state.copyWith(
          scannedUser: state.scannedUser
              .copyWith(loading: true, error: const Optional.empty())));
      try {
        final user =
            await UserService.getUserByID(event.keycloakId, silent: true);
        if (user != null) {
          emit(state.copyWith(
              scannedUser:
                  state.scannedUser.copyWith(data: user, loading: false)));
        } else {
          emit(state.copyWith(
              scannedUser: state.scannedUser.copyWith(loading: false)));
        }
      } catch (error) {
        emit(state.copyWith(
            scannedUser: state.scannedUser.copyWith(
                loading: false, error: Optional.ofNullable(error.toString()))));
      }
    });

    on<SetRating>((event, emit) {
      emit(state.copyWith(rating: event.rating));
    });
    on<SetTipAmount>((event, emit) {
      emit(state.copyWith(tipAmount: event.tipAmount.clamp(0, 999999)));
    });
    on<OnPlusTipAmount>((event, emit) {
      add(SetTipAmount(state.tipAmount + 10));
    });
    on<OnMinusTipAmount>((event, emit) {
      add(SetTipAmount(state.tipAmount - 10));
    });

    on<UploadReviewImage>((event, emit) async {
      try {
        final response = await StorageService.uploadFile(event.image);
        if (response != null) {
          emit(state.copyWith(reviewImageUrl: response.fileUrl));
        } else {
          Toast.error("Image upload failed");
        }
      } catch (e) {
        Toast.error("An error occurred while uploading the image");
      }
    });

    on<OnSubmit>((event, emit) async {
      emit(state.copyWith(isSubmitting: true));

      print('//sent');
      try {
        if (state.rating > 0) {
          final currentUser = event.context.read<AuthBloc>().state.currentUser;

          final response = await TipService.createTip(
            tipperID: currentUser!.keyCloakID,
            serviceProviderID: state.scannedUser.data!.keyCloakID,
            date: DateTime.now().toUtc().toIso8601String(),
            rating: state.rating.toInt(),
            comment: state.reviewController.text,
            amount: state.tipAmount,
            reviewImageUrl: state.reviewImageUrl,
          );
        } else {}
        emit(state.copyWith(isSubmitting: false));
      } catch (e, stackTrace) {
        print('stackrace///////:$e');
        print('stackrace///////:$stackTrace');
      }
    });

    on<OnNextButtonPressed>((event, emit) async {
      // Check if rating is 0
      if (state.rating == 0) {
        Toast.error(
            AppLocalizations.of(event.context)!.reviewStarSelectionIsRequired);
      } else {
        // Navigate to GiveTips screen
        if (event.context.mounted) {
          Navigator.push(
            event.context,
            MaterialPageRoute(builder: (context) => GiveTips()),
          );
        }
      }
    });

    on<ResetTipInputs>((event, emit) {
      add(RemoveReviewImage());
      emit(state.copyWith(
        tipAmount: 0,
        rating: 0,
        reviewController: TextEditingController(), // Clears review input
      ));
    });

    on<FetchServiceProviderTips>((event, emit) async {
      state.serviceProviderTipPagingController.processRequest(
        (page, pageSize) => TipService.getTipList(page, pageSize,
            role: UserRole.SERVICE_PROVIDER),
        event.page,
      );
    });
    on<FetchTipperTips>((event, emit) async {
      state.tipperTipPagingController.processRequest(
        (page, pageSize) =>
            TipService.getTipList(page, pageSize, role: UserRole.TIPPER),
        event.page,
      );
    });

    on<SetReview>((event, emit) {
      state.reviewController.text = event.review;
      emit(state.copyWith());
    });

    on<RemoveReviewImage>((event, emit) {
      emit(state.copyWith(reviewImageUrl: ''));
    });

    on<ForceReload>((event, emit) {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
    on<Reset>((event, emit) {
      emit(TipState());
      initializeListeners();
    });
  }
}
