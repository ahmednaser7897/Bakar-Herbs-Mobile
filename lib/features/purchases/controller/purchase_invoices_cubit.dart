import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/purchase_invoice_model.dart';
import '../data/repository/purchases_repository.dart';

@injectable
class PurchaseInvoicesCubit extends ListCubit<PurchaseInvoiceModel> {
  final PurchasesRepository _repository;
  PurchaseInvoicesCubit(this._repository);

  static PurchaseInvoicesCubit get(BuildContext context) =>
      context.read<PurchaseInvoicesCubit>();

  @override
  ApiResult<List<PurchaseInvoiceModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getPurchaseInvoices(query);

  @override
  ApiResult<bool> deleteItem(PurchaseInvoiceModel item) =>
      _repository.deletePurchaseInvoice(item.id!);
}
