import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/extensions.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_bottom_sheet.dart';
import 'package:bakar_herbs/features/customer_invoices/controller/customer_invoice_form_cubit.dart';
import 'package:bakar_herbs/features/customer_invoices/data/enums/price_type.dart';
import 'package:bakar_herbs/features/customer_invoices/data/models/customer_invoice_model.dart';
import 'package:bakar_herbs/features/customer_invoices/data/repository/customer_invoices_repository.dart';
import 'package:bakar_herbs/features/lookups/data/enums/unit_type.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';

// How much of the product, by quantity or by money, with its price while typing
Future<InvoiceLineDraft?> showInvoiceLineSheet({
  required BuildContext context,
  required ProductModel product,
  CustomerLineRequest? line,
}) async {
  return await showAppBottomSheet(
    context: context,
    title: product.name ?? '',
    body: _LineForm(product: product, line: line),
  );
}

class _LineForm extends StatefulWidget {
  final ProductModel product;
  final CustomerLineRequest? line;
  const _LineForm({required this.product, this.line});

  @override
  State<_LineForm> createState() => _LineFormState();
}

class _LineFormState extends State<_LineForm> {
  late bool _byAmount = widget.line?.amount != null;
  late int _packId = widget.line?.productPackId ?? 0;
  late bool _isManual = widget.line?.manualUnitPrice != null;
  late final _valueController = TextEditingController(
    text: FormatHelper.input(widget.line?.amount ?? widget.line?.quantity ?? 1),
  );
  late final _manualController = TextEditingController(
    text: FormatHelper.input(widget.line?.manualUnitPrice),
  );
  Timer? _timer;
  int _requestId = 0;
  CustomerLineModel? _price;
  String? _error;

  bool get _isWeight => widget.product.baseUnitType == UnitType.weight;
  String get _unitName =>
      widget.product.packs
          ?.where((x) => x.id == _packId)
          .firstOrNull
          ?.unitName ??
      widget.product.baseUnitName ??
      '';

  @override
  void initState() {
    super.initState();
    _getPrice();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _valueController.dispose();
    _manualController.dispose();
    super.dispose();
  }

  CustomerLineRequest? get _request {
    final value = FormatHelper.parse(_valueController.text) ?? 0;
    if (value <= 0) return null;
    return CustomerLineRequest(
      productId: widget.product.id,
      productPackId: _byAmount || _packId == 0 ? null : _packId,
      quantity: _byAmount ? null : value,
      amount: _byAmount ? value : null,
      manualUnitPrice: _isManual
          ? FormatHelper.parse(_manualController.text)
          : null,
    );
  }

  void _onChange([String? _]) {
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 300), _getPrice);
    setState(() {});
  }

  Future<void> _getPrice() async {
    final requestId = ++_requestId;
    final request = _request;
    if (request == null) {
      setState(() => _price = null);
      return;
    }
    final result = await getIt<CustomerInvoicesRepository>().getQuote(
      CustomerInvoiceRequest(discountAmount: 0, items: [request]),
    );
    if (!mounted || requestId != _requestId) return;
    setState(() {
      _error = result.fold((l) => l.message, (r) => null);
      _price = result.fold((l) => null, (r) => r.data?.items?.firstOrNull);
    });
  }

  void _setValue(double value) {
    _valueController.text = FormatHelper.input(value);
    _onChange();
  }

  @override
  Widget build(BuildContext context) {
    final packs = widget.product.packs ?? [];
    final quick = _byAmount
        ? <double>[5, 10, 20, 50, 100]
        : _isWeight && _packId == 0
        ? <double>[0.125, 0.25, 0.5, 1, 2]
        : <double>[1, 2, 3, 6, 12];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_isWeight) ...[
          ChoiceChips<bool>(
            items: const [false, true],
            value: _byAmount,
            title: (byAmount) =>
                byAmount ? 'By money (for 20 EGP)'.tr() : 'By quantity'.tr(),
            onChanged: (byAmount) {
              _byAmount = byAmount;
              _setValue(byAmount ? 10 : 1);
            },
          ),
          const SizedBox(height: 10),
        ],
        if (packs.isNotEmpty && !_byAmount) ...[
          ChoiceChips<int>(
            items: [0, for (final pack in packs) pack.id!],
            value: _packId,
            title: (id) => id == 0
                ? widget.product.baseUnitName ?? ''
                : packs.firstWhere((x) => x.id == id).unitName ?? '',
            onChanged: (id) {
              _packId = id;
              _onChange();
            },
          ),
          const SizedBox(height: 10),
        ],
        AppNumberField(
          controller: _valueController,
          label: _byAmount ? 'Amount'.tr() : 'Quantity'.tr(),
          suffix: _byAmount ? 'EGP'.tr() : _unitName,
          onChange: _onChange,
        ),
        const SizedBox(height: 10),
        ChoiceChips<double>(
          items: quick,
          value: FormatHelper.parse(_valueController.text),
          title: (value) => _byAmount
              ? FormatHelper.money(value)
              : switch (value) {
                  0.125 => 'Eighth'.tr(),
                  0.25 => 'Quarter'.tr(),
                  0.5 => 'Half'.tr(),
                  _ => FormatHelper.quantity(value),
                },
          onChanged: _setValue,
        ),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: _isManual,
          title: Text('Another price'.tr(), style: AppTextStyle.body),
          onChanged: (value) {
            _isManual = value ?? false;
            if (_isManual && _manualController.text.isEmpty) {
              _manualController.text = FormatHelper.input(_price?.unitPrice);
            }
            _onChange();
          },
        ),
        if (_isManual)
          AppNumberField(
            controller: _manualController,
            label:
                '${'Price of one'.tr()} ${_byAmount ? widget.product.baseUnitName ?? '' : _unitName}',
            suffix: 'EGP'.tr(),
            onChange: _onChange,
          ),
        const SizedBox(height: 6),
        if (_error != null)
          NoteBox(text: _error!, color: AppColors.error)
        else ...[
          InfoLine(
            label: _price?.priceType?.title ?? 'Price'.tr(),
            value: _price == null
                ? '-'
                : '${FormatHelper.quantity(_price!.quantity)} ${_price!.unitName} × ${FormatHelper.number(_price!.unitPrice)}',
          ),
          InfoLine(
            label: 'Total'.tr(),
            value: _price == null ? '-' : FormatHelper.money(_price!.lineTotal),
            isBold: true,
          ),
          if (_price?.isBelowCost == true)
            NoteBox(
              text: 'This price is below the cost'.tr(),
              color: AppColors.error,
              icon: Icons.warning_amber_rounded,
            ),
        ],
        SizedBox(height: 1.h),
        CustomButton(
          text: widget.line == null ? 'Add to the invoice'.tr() : 'Save'.tr(),
          onTap: () {
            final request = _request;
            if (request == null || _error != null) return;
            Navigator.pop(
              context,
              InvoiceLineDraft(request: request, product: widget.product),
            );
          },
        ),
      ],
    );
  }
}
