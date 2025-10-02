part of 'loader_bloc.dart';

class LoaderState extends Equatable {
  final bool loading;
  final bool opaque;

  const LoaderState({this.loading = true, this.opaque = true});

  LoaderState copyWith({bool? loading, bool? opaque}) => LoaderState(
        loading: loading ?? this.loading,
        opaque: opaque ?? this.opaque,
      );

  @override
  List<Object> get props => [loading, opaque];
}
