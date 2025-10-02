import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:tipapp/services/rating/rating.service.dart';
import 'package:tipapp/types/types.dart';

part 'rating_event.dart';
part 'rating_state.dart';

class RatingBloc extends Bloc<RatingEvent, RatingState> {
  RatingBloc() : super(RatingState()) {
    on<FetchRatingSummary>((event, emit) async {
      if (!event.context.mounted) return;
      emit(state.copyWith(summary: state.summary.copyWith(loading: event.useLoader)));
      final summary = await RatingService.getRatingSummary(useCache: false);
      emit(state.copyWith(summary: DataObject(summary, loading: false, initialFetchComplete: true)));
    });
    on<ForceReload>((event, emit) async {
      emit(state.copyWith(forceReload: DateTime.now().millisecondsSinceEpoch));
    });
  }
}
