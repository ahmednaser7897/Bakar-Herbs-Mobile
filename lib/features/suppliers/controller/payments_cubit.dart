import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/supplier_payment_model.dart';
import '../data/repository/suppliers_repository.dart';

@injectable
class PaymentsCubit extends ListCubit<SupplierPaymentModel> {
  final SuppliersRepository _repository;
  PaymentsCubit(this._repository);

  static PaymentsCubit get(BuildContext context) =>
      context.read<PaymentsCubit>();

  @override
  ApiResult<List<SupplierPaymentModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getPayments(query);

  @override
  ApiResult<bool> deleteItem(SupplierPaymentModel item) =>
      _repository.deletePayment(item.id!);
}
