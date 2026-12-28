import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/customer_invoice_model.dart';
import '../data/repository/customer_invoices_repository.dart';

@injectable
class CustomerInvoicesCubit extends ListCubit<CustomerInvoiceModel> {
  final CustomerInvoicesRepository _repository;
  CustomerInvoicesCubit(this._repository);

  static CustomerInvoicesCubit get(BuildContext context) =>
      context.read<CustomerInvoicesCubit>();

  @override
  ApiResult<List<CustomerInvoiceModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getCustomerInvoices(query);

  @override
  ApiResult<bool> deleteItem(CustomerInvoiceModel item) =>
      _repository.deleteCustomerInvoice(item.id!);
}
