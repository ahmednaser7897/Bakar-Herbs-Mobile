part of 'save_cubit.dart';

abstract class SaveState {}

class SaveInitState extends SaveState {}

class SaveLoading extends SaveState {}

class SaveSuccess extends SaveState {
  final BaseResponse<dynamic> response;
  SaveSuccess({required this.response});
}

class SaveError extends SaveState {
  final String error;
  SaveError({required this.error});
}
