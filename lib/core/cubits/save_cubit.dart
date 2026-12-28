import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/base_response.dart';
import 'load_cubit.dart';

part 'save_state.dart';

// Sends one change (add, edit, stop, pay...) and says how it ended.
class SaveCubit extends Cubit<SaveState> {
  SaveCubit() : super(SaveInitState());

  Future<void> save(ApiResult<dynamic> request) async {
    emit(SaveLoading());
    final result = await request;
    if (isClosed) return;
    result.fold(
      (l) => emit(SaveError(error: l.message)),
      (r) => emit(SaveSuccess(response: r)),
    );
  }
}
