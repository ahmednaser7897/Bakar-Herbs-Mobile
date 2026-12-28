import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/extensions.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_bottom_sheet.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';

// Asks for one product of an order: how it was packed, how many and for how much
Future<PurchaseLineModel?> showPurchaseLineSheet({
  required BuildContext context,
  required ProductModel product,
  PurchaseLineModel? line,
  bool hasExpiry = true,
}) async {
  return await showAppBottomSheet(
    context: context,
    title: product.name ?? '',
    body: _LineForm(product: product, line: line, hasExpiry: hasExpiry),
  );
}

class _LineForm extends StatefulWidget {
  final ProductModel product;
  final PurchaseLineModel? line;
  final bool hasExpiry;
  const _LineForm({required this.product, this.line, required this.hasExpiry});

  @override
  State<_LineForm> createState() => _LineFormState();
}

class _LineFormState extends State<_LineForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final _quantityController = TextEditingController(
    text: FormatHelper.input(widget.line?.quantity),
  );
  late final _priceController = TextEditingController(
    text: FormatHelper.input(widget.line?.unitPrice),
  );
  // 0 = the base unit
  late int _packId = widget.line?.productPackId ?? 0;
  late String? _expiry = widget.line?.expiryDate;

  ProductPackModel? get _pack =>
      widget.product.packs?.where((x) => x.id == _packId).firstOrNull;
  String get _unitName => _pack?.unitName ?? widget.product.baseUnitName ?? '';

  @override
  void dispose() {
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final quantity = FormatHelper.parse(_quantityController.text)!;
    final price = FormatHelper.parse(_priceController.text)!;
    Navigator.pop(
      context,
      PurchaseLineModel(
        productId: widget.product.id,
        productName: widget.product.name,
        productPackId: _packId == 0 ? null : _packId,
        unitName: _unitName,
        quantity: quantity,
        unitPrice: price,
        lineTotal: quantity * price,
        expiryDate: _expiry,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final quantity = FormatHelper.parse(_quantityController.text) ?? 0;
    final price = FormatHelper.parse(_priceController.text) ?? 0;
    final packs = widget.product.packs ?? [];
    final unitCost = price / (_pack?.baseQuantity ?? 1);
    final oldCost = widget.product.lastPurchaseCost;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (packs.isNotEmpty) ...[
            ChoiceChips<int>(
              items: [0, for (final pack in packs) pack.id!],
              value: _packId,
              title: (id) => id == 0
                  ? widget.product.baseUnitName ?? ''
                  : packs.firstWhere((x) => x.id == id).unitName ?? '',
              onChanged: (id) => setState(() => _packId = id),
            ),
            const SizedBox(height: 14),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppNumberField(
                  controller: _quantityController,
                  label: 'Quantity'.tr(),
                  suffix: _unitName,
                  isRequired: true,
                  onChange: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppNumberField(
                  controller: _priceController,
                  label: '${'Price of one'.tr()} $_unitName',
                  isRequired: true,
                  onChange: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          if (widget.hasExpiry) ...[
            const SizedBox(height: 14),
            AppDateField(
              label: 'Expiry date (optional)'.tr(),
              value: _expiry,
              isRequired: false,
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 3650)),
              onChanged: (date) => setState(() => _expiry = date),
            ),
          ],
          const SizedBox(height: 10),
          InfoLine(
            label: 'Total'.tr(),
            value: FormatHelper.money(quantity * price),
            isBold: true,
          ),
          if (price > 0)
            InfoLine(
              label: '${'Cost of one'.tr()} ${widget.product.baseUnitName}',
              value: FormatHelper.money(unitCost),
            ),
          if (price > 0 && oldCost != null && unitCost > oldCost)
            NoteBox(
              text:
                  '${'More than the last cost'.tr()} (${FormatHelper.money(oldCost)})',
            ),
          SizedBox(height: 1.h),
          CustomButton(
            text: widget.line == null ? 'Add'.tr() : 'Save'.tr(),
            onTap: _save,
          ),
        ],
      ),
    );
  }
}
