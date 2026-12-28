import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/base_response.dart';
import '../network/error_handler.dart';

part 'load_state.dart';

typedef ApiResult<T> = Future<Either<Failure, BaseResponse<T>>>;

// One request whose answer fills a screen: details, home and reports.
class LoadCubit<T> extends Cubit<LoadState> {
  final ApiResult<T> Function() _request;
  LoadCubit(this._request) : super(LoadInitState());

  T? data;

  Future<void> load() async {
    // On a refresh the old data stays on the screen
    if (data == null) emit(LoadLoading());
    final result = await _request();
    if (isClosed) return;
    result.fold((l) => emit(LoadError(error: l.message)), (r) {
      data = r.data;
      emit(LoadLoaded());
    });
  }
}

// Several requests for one screen: they run together, and one failure fails all.
ApiResult<R> loadTogether<R>(
  List<ApiResult<dynamic>> requests,
  R Function(List<dynamic> data) build,
) async {
  final data = <dynamic>[];
  for (final result in await Future.wait(requests)) {
    final failure = result.fold<Failure?>((l) => l, (r) {
      data.add(r.data);
      return null;
    });
    if (failure != null) return Left(failure);
  }
  return Right(BaseResponse(200, true, null, null, build(data)));
}
