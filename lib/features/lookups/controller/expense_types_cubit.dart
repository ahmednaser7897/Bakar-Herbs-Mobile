import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/expense_type_model.dart';
import '../data/repository/lookups_repository.dart';

@injectable
class ExpenseTypesCubit extends ListCubit<ExpenseTypeModel> {
  final LookupsRepository _repository;
  ExpenseTypesCubit(this._repository);

  static ExpenseTypesCubit get(BuildContext context) =>
      context.read<ExpenseTypesCubit>();

  @override
  ApiResult<List<ExpenseTypeModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getExpenseTypes(query);

  @override
  ApiResult<bool> deleteItem(ExpenseTypeModel item) =>
      _repository.deleteExpenseType(item.id!);
}
