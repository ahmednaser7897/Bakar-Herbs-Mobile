import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/custom_selection_menu.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_return_model.dart';
import 'package:bakar_herbs/features/purchases/data/repository/purchases_repository.dart';
import 'package:bakar_herbs/features/purchases/view/widgets/purchase_lines_field.dart';
import 'package:bakar_herbs/features/suppliers/data/enums/payment_method.dart';

// From an order, the quantity that goes back is written beside each product.
// From a supplier, the products are chosen like in a purchase invoice.
class PurchaseReturnFormScreen extends StatefulWidget {
  final PurchaseInvoiceModel? invoice;
  final int? supplierId;
  final String? supplierName;
  const PurchaseReturnFormScreen({
    super.key,
    this.invoice,
    this.supplierId,
    this.supplierName,
  });

  @override
  State<PurchaseReturnFormScreen> createState() =>
      _PurchaseReturnFormScreenState();
}

class _PurchaseReturnFormScreenState extends State<PurchaseReturnFormScreen> {
  late final List<PurchaseLineModel> _orderLines = widget.invoice?.items ?? [];
  late final List<TextEditingController> _quantities = [
    for (final _ in _orderLines) TextEditingController(),
  ];
  final _refundController = TextEditingController();
  final _notesController = TextEditingController();
  List<PurchaseLineModel> _lines = [];
  String? _date = FormatHelper.serverDate(DateTime.now());
  PaymentMethod _method = PaymentMethod.cash;

  List<PurchaseLineRequest> get _items => [
    for (final (index, line) in _orderLines.indexed)
      if ((FormatHelper.parse(_quantities[index].text) ?? 0) > 0)
        PurchaseLineRequest(
          productId: line.productId,
          productPackId: line.productPackId,
          quantity: FormatHelper.parse(_quantities[index].text),
          unitPrice: line.unitPrice,
        ),
    for (final line in _lines)
      PurchaseLineRequest(
        productId: line.productId,
        productPackId: line.productPackId,
        quantity: line.quantity,
        unitPrice: line.unitPrice,
      ),
  ];

  double get _total =>
      _items.fold(0, (sum, x) => sum + x.quantity! * x.unitPrice!);
  double get _refund => FormatHelper.parse(_refundController.text) ?? 0;

  @override
  void dispose() {
    for (final controller in _quantities) {
      controller.dispose();
    }
    _refundController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: 'Return to the supplier'.tr(),
      footer: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: InfoLine(
          label: 'Value of the return'.tr(),
          value: FormatHelper.money(_total),
          isBold: true,
        ),
      ),
      onSave: () {
        if (_items.isEmpty) {
          CustomToast.show(
            message: 'Write what goes back'.tr(),
            type: ToastType.error,
          );
          return null;
        }
        return getIt<PurchasesRepository>().addPurchaseReturn(
          PurchaseReturnRequest(
            supplierId: widget.invoice?.supplierId ?? widget.supplierId,
            purchaseInvoiceId: widget.invoice?.id,
            returnDate: _date,
            refundAmount: _refund,
            refundMethod: _refund > 0 ? _method : null,
            notes: _notesController.text.trim(),
            items: _items,
          ),
        );
      },
      children: [
        Text(
          widget.invoice?.supplierName ?? widget.supplierName ?? '',
          style: AppTextStyle.smallHeadline,
        ),
        AppDateField(
          label: 'Date'.tr(),
          value: _date,
          onChanged: (date) => setState(() => _date = date),
        ),
        if (widget.invoice == null)
          PurchaseLinesField(
            lines: _lines,
            hasExpiry: false,
            onChanged: (lines) => setState(() => _lines = lines),
          ),
        for (final (index, line) in _orderLines.indexed)
          AppCard(
            margin: EdgeInsets.zero,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        line.productName ?? '',
                        style: AppTextStyle.subTitle,
                      ),
                      Text(
                        '${'Bought'.tr()} ${FormatHelper.quantity(line.quantity)} ${line.unitName}',
                        style: AppTextStyle.subBody,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 130,
                  child: AppNumberField(
                    controller: _quantities[index],
                    label: 'Goes back'.tr(),
                    onChange: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
          ),
        AppNumberField(
          controller: _refundController,
          label: 'Money the supplier gave back'.tr(),
          suffix: 'EGP'.tr(),
          onChange: (_) => setState(() {}),
        ),
        if (_refund > 0)
          CustomSelectionMenu<PaymentMethod>(
            label: 'Payment method',
            items: PaymentMethod.values,
            value: _method,
            itemToString: (method) => method.title,
            onChanged: (method) => setState(() => _method = method ?? _method),
          )
        else
          NoteBox(
            text: 'If no money came back, the value is taken off what you owe.'
                .tr(),
          ),
        CustomTextField(
          controller: _notesController,
          hint: 'Notes (optional)'.tr(),
        ),
      ],
    );
  }
}
