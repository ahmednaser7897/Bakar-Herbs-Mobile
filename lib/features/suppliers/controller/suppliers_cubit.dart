import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/supplier_model.dart';
import '../data/repository/suppliers_repository.dart';

@injectable
class SuppliersCubit extends ListCubit<SupplierModel> {
  final SuppliersRepository _repository;
  SuppliersCubit(this._repository);

  static SuppliersCubit get(BuildContext context) =>
      context.read<SuppliersCubit>();

  @override
  ApiResult<List<SupplierModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getSuppliers(query);

  @override
  ApiResult<bool> deleteItem(SupplierModel item) =>
      _repository.deleteSupplier(item.id!);
}
