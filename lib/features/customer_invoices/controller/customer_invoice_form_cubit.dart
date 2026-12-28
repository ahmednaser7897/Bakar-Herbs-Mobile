import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/features/offers/data/enums/offer_type.dart';
import 'package:bakar_herbs/features/offers/data/models/offer_model.dart';
import 'package:bakar_herbs/features/offers/data/repository/offers_repository.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';

import '../data/models/customer_invoice_model.dart';
import '../data/repository/customer_invoices_repository.dart';

part 'customer_invoice_form_state.dart';

// A line of the invoice while it is written. product is null for a bundle.
class InvoiceLineDraft {
  final CustomerLineRequest request;
  final ProductModel? product;
  const InvoiceLineDraft({required this.request, this.product});
}

// The server decides every price, so the phone and the saved invoice never differ:
// each change sends the lines to "quote" and shows what comes back.
@injectable
class CustomerInvoiceFormCubit extends Cubit<InvoiceFormState> {
  final CustomerInvoicesRepository _repository;
  final OffersRepository _offersRepository;
  CustomerInvoiceFormCubit(this._repository, this._offersRepository)
    : super(InvoiceFormInitState());

  static CustomerInvoiceFormCubit get(BuildContext context) =>
      context.read<CustomerInvoiceFormCubit>();

  List<InvoiceLineDraft> lines = [];
  List<OfferModel> bundles = [];
  CustomerInvoiceModel? quote;
  double discount = 0;
  String customerName = '';
  int _requestId = 0;

  // True when the shown prices belong to the lines on the screen
  bool get isReady => lines.isNotEmpty && state is InvoiceReady;

  CustomerInvoiceRequest get request => CustomerInvoiceRequest(
    customerName: customerName.trim().isEmpty ? null : customerName.trim(),
    discountAmount: discount,
    items: [for (final line in lines) line.request],
  );

  Future<void> getBundles() async {
    final result = await _offersRepository.getOffers({'onlyRunning': true});
    if (isClosed) return;
    result.fold((l) {}, (r) {
      bundles = (r.data ?? [])
          .where((x) => x.type == OfferType.bundle)
          .toList();
      if (state is InvoiceFormInitState) emit(InvoiceFormInitState());
    });
  }

  void addBundle(OfferModel offer) {
    final index = lines.indexWhere((x) => x.request.offerId == offer.id);
    if (index == -1) {
      return addLine(
        InvoiceLineDraft(
          request: CustomerLineRequest(offerId: offer.id, quantity: 1),
        ),
      );
    }
    final quantity = (lines[index].request.quantity ?? 0) + 1;
    updateLine(
      index,
      InvoiceLineDraft(
        request: CustomerLineRequest(offerId: offer.id, quantity: quantity),
      ),
    );
  }

  void addLine(InvoiceLineDraft line) {
    lines = [...lines, line];
    getQuote();
  }

  void updateLine(int index, InvoiceLineDraft line) {
    lines = [...lines]..[index] = line;
    getQuote();
  }

  void removeLine(int index) {
    lines = [...lines]..removeAt(index);
    getQuote();
  }

  void setDiscount(double value) {
    discount = value;
    getQuote();
  }

  Future<void> getQuote() async {
    // Only the answer of the newest change counts
    final requestId = ++_requestId;
    if (lines.isEmpty) {
      quote = null;
      emit(InvoiceFormInitState());
      return;
    }
    emit(InvoicePricing());
    final result = await _repository.getQuote(request);
    if (isClosed || requestId != _requestId) return;
    result.fold((l) => emit(InvoicePriceError(error: l.message)), (r) {
      quote = r.data;
      emit(InvoiceReady());
    });
  }
}
