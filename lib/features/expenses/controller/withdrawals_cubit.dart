import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/owner_withdrawal_model.dart';
import '../data/repository/expenses_repository.dart';

@injectable
class WithdrawalsCubit extends ListCubit<OwnerWithdrawalModel> {
  final ExpensesRepository _repository;
  WithdrawalsCubit(this._repository);

  static WithdrawalsCubit get(BuildContext context) =>
      context.read<WithdrawalsCubit>();

  @override
  ApiResult<List<OwnerWithdrawalModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getWithdrawals(query);

  @override
  ApiResult<bool> deleteItem(OwnerWithdrawalModel item) =>
      _repository.deleteWithdrawal(item.id!);
}
