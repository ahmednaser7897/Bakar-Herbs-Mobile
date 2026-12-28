part of 'list_cubit.dart';

abstract class ListState {}

class ListInitState extends ListState {}

class ListLoading extends ListState {}

class ListLoaded extends ListState {}

class ListError extends ListState {
  final String error;
  ListError({required this.error});
}

class PaginationLoading extends ListState {}

class ListActionSuccess extends ListState {
  final String message;
  ListActionSuccess({required this.message});
}

class ListActionError extends ListState {
  final String error;
  ListActionError({required this.error});
}
