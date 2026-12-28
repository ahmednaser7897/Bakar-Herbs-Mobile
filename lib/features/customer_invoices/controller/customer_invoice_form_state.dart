part of 'customer_invoice_form_cubit.dart';

abstract class InvoiceFormState {}

class InvoiceFormInitState extends InvoiceFormState {}

class InvoicePricing extends InvoiceFormState {}

class InvoiceReady extends InvoiceFormState {}

class InvoicePriceError extends InvoiceFormState {
  final String error;
  InvoicePriceError({required this.error});
}
