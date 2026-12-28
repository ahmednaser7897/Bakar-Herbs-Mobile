import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/purchase_return_model.dart';
import '../data/repository/purchases_repository.dart';

@injectable
class PurchaseReturnsCubit extends ListCubit<PurchaseReturnModel> {
  final PurchasesRepository _repository;
  PurchaseReturnsCubit(this._repository);

  static PurchaseReturnsCubit get(BuildContext context) =>
      context.read<PurchaseReturnsCubit>();

  @override
  ApiResult<List<PurchaseReturnModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getPurchaseReturns(query);

  @override
  ApiResult<bool> deleteItem(PurchaseReturnModel item) =>
      _repository.deletePurchaseReturn(item.id!);
}
