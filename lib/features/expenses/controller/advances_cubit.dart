import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/worker_advance_model.dart';
import '../data/repository/expenses_repository.dart';

@injectable
class AdvancesCubit extends ListCubit<WorkerAdvanceModel> {
  final ExpensesRepository _repository;
  AdvancesCubit(this._repository);

  static AdvancesCubit get(BuildContext context) =>
      context.read<AdvancesCubit>();

  @override
  ApiResult<List<WorkerAdvanceModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getAdvances(query);

  @override
  ApiResult<bool> deleteItem(WorkerAdvanceModel item) =>
      _repository.deleteAdvance(item.id!);
}
