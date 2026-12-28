import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/pickers.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/componnents/custom_selection_menu.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/purchases/data/repository/purchases_repository.dart';
import 'package:bakar_herbs/features/suppliers/data/enums/payment_method.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_payment_model.dart';
import 'package:bakar_herbs/features/suppliers/data/repository/suppliers_repository.dart';

class PaymentFormScreen extends StatefulWidget {
  final SupplierPaymentModel? payment;
  final int? supplierId;
  final String? supplierName;
  final int? purchaseInvoiceId;
  final String? purchaseInvoiceDate;
  final double? remaining;
  const PaymentFormScreen({
    super.key,
    this.payment,
    this.supplierId,
    this.supplierName,
    this.purchaseInvoiceId,
    this.purchaseInvoiceDate,
    this.remaining,
  });

  @override
  State<PaymentFormScreen> createState() => _PaymentFormScreenState();
}

class _PaymentFormScreenState extends State<PaymentFormScreen> {
  SupplierPaymentModel? get _old => widget.payment;

  late final _amountController = TextEditingController(
    text: FormatHelper.input(_old?.amount),
  );
  late final _detailsController = TextEditingController(text: _old?.details);
  late int? _supplierId = _old?.supplierId ?? widget.supplierId;
  late String? _supplierName = _old?.supplierName ?? widget.supplierName;
  late int? _orderId = _old?.purchaseInvoiceId ?? widget.purchaseInvoiceId;
  late String? _orderDate =
      _old?.purchaseInvoiceDate ?? widget.purchaseInvoiceDate;
  late double? _remaining = widget.remaining;
  late PaymentMethod _method = _old?.method ?? PaymentMethod.cash;
  late String? _date = _old?.paidAt ?? FormatHelper.serverDate(DateTime.now());

  @override
  void dispose() {
    _amountController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  // The orders of this supplier that still have money left
  ApiResult<List<PickerItem>> _orders(Map<String, dynamic> query) async {
    final result = await getIt<PurchasesRepository>().getPurchaseInvoices({
      'supplierId': _supplierId,
    });
    return result.map(
      (r) => BaseResponse(r.statusCode, r.status, r.message, null, [
        for (final order in r.data ?? [])
          if ((order.remaining ?? 0) > 0)
            PickerItem(
              id: order.id!,
              title:
                  '${FormatHelper.date(order.invoiceDate)} • ${'Remaining'.tr()} ${FormatHelper.money(order.remaining)}',
              subtitle: order.summary,
              data: order,
            ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: 'Supplier payment'.tr(),
      onSave: () {
        final body = SupplierPaymentRequest(
          supplierId: _supplierId,
          purchaseInvoiceId: _orderId,
          amount: FormatHelper.parse(_amountController.text),
          method: _method,
          paidAt: _date,
          details: _detailsController.text.trim(),
        );
        final repository = getIt<SuppliersRepository>();
        return _old == null
            ? repository.addPayment(body)
            : repository.updatePayment(_old!.id!, body);
      },
      children: [
        AppPickerField(
          label: 'Supplier'.tr(),
          value: _supplierName,
          isRequired: true,
          loader: Pickers.suppliers,
          onAdd: (context) => Navigator.pushNamed(context, Routes.supplierForm),
          onChanged: (item) => setState(() {
            _supplierId = item?.id;
            _supplierName = item?.title;
            _orderId = null;
            _orderDate = null;
            _remaining = null;
          }),
        ),
        if (_supplierId != null)
          AppPickerField(
            label: 'For which order? (optional)'.tr(),
            value: _orderDate == null
                ? null
                : '${'Order of'.tr()} ${FormatHelper.date(_orderDate)}',
            loader: _orders,
            onChanged: (item) => setState(() {
              _orderId = item?.id;
              _orderDate = item?.data.invoiceDate;
              _remaining = item?.data.remaining;
            }),
          ),
        if (_orderId == null)
          NoteBox(
            text: 'Without an order, it lowers the total of the supplier only.'
                .tr(),
          )
        else if (_remaining != null)
          SectionTitle(
            title: '${'Remaining'.tr()}: ${FormatHelper.money(_remaining)}',
            action: 'Pay all of it'.tr(),
            onAction: () =>
                _amountController.text = FormatHelper.input(_remaining),
          ),
        AppNumberField(
          controller: _amountController,
          label: 'Amount'.tr(),
          suffix: 'EGP'.tr(),
          isRequired: true,
        ),
        CustomSelectionMenu<PaymentMethod>(
          label: 'Payment method',
          items: PaymentMethod.values,
          value: _method,
          itemToString: (method) => method.title,
          onChanged: (method) => setState(() => _method = method ?? _method),
        ),
        AppDateField(
          label: 'Date'.tr(),
          value: _date,
          onChanged: (date) => setState(() => _date = date),
        ),
        CustomTextField(
          controller: _detailsController,
          hint: 'Notes (optional)'.tr(),
        ),
        if (_old != null)
          AppDeleteButton(
            title: 'Delete this payment?'.tr(),
            onDelete: () =>
                getIt<SuppliersRepository>().deletePayment(_old!.id!),
          ),
      ],
    );
  }
}
