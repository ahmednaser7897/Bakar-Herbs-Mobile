part of 'load_cubit.dart';

abstract class LoadState {}

class LoadInitState extends LoadState {}

class LoadLoading extends LoadState {}

class LoadLoaded extends LoadState {}

class LoadError extends LoadState {
  final String error;
  LoadError({required this.error});
}
