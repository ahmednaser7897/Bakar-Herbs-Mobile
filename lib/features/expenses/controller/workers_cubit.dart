import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/worker_model.dart';
import '../data/repository/expenses_repository.dart';

@injectable
class WorkersCubit extends ListCubit<WorkerModel> {
  final ExpensesRepository _repository;
  WorkersCubit(this._repository);

  static WorkersCubit get(BuildContext context) => context.read<WorkersCubit>();

  @override
  ApiResult<List<WorkerModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getWorkers(query);

  @override
  ApiResult<bool> deleteItem(WorkerModel item) =>
      _repository.deleteWorker(item.id!);
}
