import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/expense_model.dart';
import '../data/repository/expenses_repository.dart';

@injectable
class ExpensesCubit extends ListCubit<ExpenseModel> {
  final ExpensesRepository _repository;
  ExpensesCubit(this._repository);

  static ExpensesCubit get(BuildContext context) =>
      context.read<ExpensesCubit>();

  @override
  ApiResult<List<ExpenseModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getExpenses(query);

  @override
  ApiResult<bool> deleteItem(ExpenseModel item) =>
      _repository.deleteExpense(item.id!);
}
