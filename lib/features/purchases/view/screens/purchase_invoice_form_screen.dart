import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/pickers.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_images_field.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/custom_selection_menu.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/componnents/show_bottom_sheet.dart';
import 'package:bakar_herbs/features/products/data/repository/products_repository.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:bakar_herbs/features/purchases/data/repository/purchases_repository.dart';
import 'package:bakar_herbs/features/purchases/view/widgets/purchase_lines_field.dart';
import 'package:bakar_herbs/features/suppliers/data/enums/payment_method.dart';

class PurchaseInvoiceFormScreen extends StatefulWidget {
  final PurchaseInvoiceModel? invoice;
  final int? supplierId;
  final String? supplierName;
  const PurchaseInvoiceFormScreen({
    super.key,
    this.invoice,
    this.supplierId,
    this.supplierName,
  });

  @override
  State<PurchaseInvoiceFormScreen> createState() =>
      _PurchaseInvoiceFormScreenState();
}

class _PurchaseInvoiceFormScreenState extends State<PurchaseInvoiceFormScreen> {
  PurchaseInvoiceModel? get _old => widget.invoice;

  late final _discountController = TextEditingController(
    text: (_old?.discountAmount ?? 0) == 0
        ? ''
        : FormatHelper.input(_old?.discountAmount),
  );
  final _paidController = TextEditingController();
  late final _openingController = TextEditingController(
    text: _old?.isOpeningBalance == true ? FormatHelper.input(_old?.total) : '',
  );
  late final _notesController = TextEditingController(text: _old?.notes);

  late int? _supplierId = _old?.supplierId ?? widget.supplierId;
  late String? _supplierName = _old?.supplierName ?? widget.supplierName;
  late String? _date =
      _old?.invoiceDate ?? FormatHelper.serverDate(DateTime.now());
  late List<PurchaseLineModel> _lines = [...?_old?.items];
  late List<String> _images = _old?.imageUrls ?? [];
  late bool _isOpening = _old?.isOpeningBalance ?? false;
  PaymentMethod _method = PaymentMethod.cash;

  double get _total => _isOpening
      ? FormatHelper.parse(_openingController.text) ?? 0
      : _lines.fold(0.0, (sum, x) => sum + (x.lineTotal ?? 0)) -
            (FormatHelper.parse(_discountController.text) ?? 0);
  double get _paid => _old == null
      ? FormatHelper.parse(_paidController.text) ?? 0
      : _old!.paidAmount ?? 0;

  @override
  void dispose() {
    _discountController.dispose();
    _paidController.dispose();
    _openingController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _error(String message) =>
      CustomToast.show(message: message.tr(), type: ToastType.error);

  PurchaseInvoiceRequest? _body() {
    if (!_isOpening && _lines.isEmpty) {
      _error('Add one product at least');
      return null;
    }
    if (_supplierId == null && (_isOpening || _total - _paid > 0.004)) {
      _error('There is money left, so choose the supplier');
      return null;
    }
    return PurchaseInvoiceRequest(
      supplierId: _supplierId,
      invoiceDate: _date,
      isOpeningBalance: _isOpening,
      openingTotal: _isOpening ? _total : null,
      discountAmount: _isOpening
          ? null
          : FormatHelper.parse(_discountController.text),
      paidAmount: _old == null && !_isOpening ? _paid : null,
      paymentMethod: _method,
      notes: _notesController.text.trim(),
      imageUrls: _images,
      items: [
        if (!_isOpening)
          for (final line in _lines)
            PurchaseLineRequest(
              productId: line.productId,
              productPackId: line.productPackId,
              quantity: line.quantity,
              unitPrice: line.unitPrice,
              expiryDate: line.expiryDate,
              prices: line.prices,
            ),
      ],
    );
  }

  // The cost of these products went up: a good moment to review their prices
  Future<void> _showCostAlerts(List<CostAlertModel> alerts) async {
    await showAppBottomSheet(
      context: context,
      title: 'Products whose cost went up'.tr(),
      body: Builder(
        builder: (context) => Column(
          children: [
            for (final alert in alerts)
              AppCard(
                onTap: () async {
                  final result = await getIt<ProductsRepository>().getProduct(
                    alert.productId!,
                  );
                  final product = result.fold((l) => null, (r) => r.data);
                  if (product != null && context.mounted) {
                    Navigator.pushNamed(
                      context,
                      Routes.productForm,
                      arguments: product,
                    );
                  }
                },
                child: Column(
                  children: [
                    InfoLine(
                      label: alert.productName ?? '',
                      value: 'Edit the price'.tr(),
                      color: AppColors.secondary,
                      isBold: true,
                    ),
                    InfoLine(
                      label: 'Cost'.tr(),
                      value:
                          '${FormatHelper.number(alert.oldCost)} ← ${FormatHelper.money(alert.newCost)}',
                      color: AppColors.error,
                    ),
                    InfoLine(
                      label: 'Retail price'.tr(),
                      value: FormatHelper.money(alert.retailPrice),
                    ),
                  ],
                ),
              ),
            CustomButton(
              text: 'Done'.tr(),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: _old == null
          ? 'New purchase invoice'.tr()
          : 'Edit purchase invoice'.tr(),
      footer: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(
          children: [
            InfoLine(
              label: 'Total'.tr(),
              value: FormatHelper.money(_total),
              isBold: true,
            ),
            InfoLine(
              label: 'Remaining'.tr(),
              value: FormatHelper.money(_total - _paid),
              color: AppColors.burgundy,
              isBold: true,
            ),
          ],
        ),
      ),
      onSave: () {
        final body = _body();
        if (body == null) return null;
        final repository = getIt<PurchasesRepository>();
        return _old == null
            ? repository.addPurchaseInvoice(body)
            : repository.updatePurchaseInvoice(_old!.id!, body);
      },
      onSuccess: (response) async {
        final alerts =
            (response.data as SavePurchaseResultModel?)?.costAlerts ?? [];
        if (alerts.isNotEmpty) await _showCostAlerts(alerts);
        if (context.mounted) Navigator.pop(context, true);
      },
      children: [
        AppPickerField(
          label: 'Supplier'.tr(),
          value: _supplierName,
          loader: Pickers.suppliers,
          onAdd: (context) => Navigator.pushNamed(context, Routes.supplierForm),
          onChanged: (item) => setState(() {
            _supplierId = item?.id;
            _supplierName = item?.title;
          }),
        ),
        AppDateField(
          label: 'Order date'.tr(),
          value: _date,
          onChanged: (date) => setState(() => _date = date),
        ),
        if (_old == null)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _isOpening,
            title: Text(
              'Old money owed to the supplier'.tr(),
              style: AppTextStyle.subTitle,
            ),
            subtitle: Text(
              'From before the app, with no products'.tr(),
              style: AppTextStyle.subBody,
            ),
            onChanged: (value) => setState(() => _isOpening = value),
          ),
        if (_isOpening)
          AppNumberField(
            controller: _openingController,
            label: 'Amount'.tr(),
            suffix: 'EGP'.tr(),
            isRequired: true,
            onChange: (_) => setState(() {}),
          )
        else ...[
          PurchaseLinesField(
            lines: _lines,
            onChanged: (lines) => setState(() => _lines = lines),
          ),
          AppNumberField(
            controller: _discountController,
            label: 'Discount on the whole order'.tr(),
            suffix: 'EGP'.tr(),
            onChange: (_) => setState(() {}),
          ),
          if (_old == null) ...[
            AppNumberField(
              controller: _paidController,
              label: 'Paid now'.tr(),
              suffix: 'EGP'.tr(),
              onChange: (_) => setState(() {}),
            ),
            if (_paid > 0)
              CustomSelectionMenu<PaymentMethod>(
                label: 'Payment method',
                items: PaymentMethod.values,
                value: _method,
                itemToString: (method) => method.title,
                onChanged: (method) =>
                    setState(() => _method = method ?? _method),
              ),
          ],
          AppImagesField(
            label: 'Pictures of the paper invoice'.tr(),
            images: _images,
            onChanged: (images) => setState(() => _images = images),
          ),
        ],
        CustomTextField(
          controller: _notesController,
          hint: 'Notes (optional)'.tr(),
          max: 3,
        ),
      ],
    );
  }
}
