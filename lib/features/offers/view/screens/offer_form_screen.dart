import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/pickers.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/componnents/custom_selection_menu.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/offers/data/enums/offer_type.dart';
import 'package:bakar_herbs/features/offers/data/models/offer_model.dart';
import 'package:bakar_herbs/features/offers/data/repository/offers_repository.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';

class OfferFormScreen extends StatefulWidget {
  final OfferModel? offer;
  const OfferFormScreen({super.key, this.offer});

  @override
  State<OfferFormScreen> createState() => _OfferFormScreenState();
}

class _ItemDraft {
  final int productId;
  final String name;
  final String unitName;
  final double retailPrice;
  final double? cost;
  final TextEditingController quantity;
  _ItemDraft({
    required this.productId,
    required this.name,
    required this.unitName,
    required this.retailPrice,
    this.cost,
    double quantity = 1,
  }) : quantity = TextEditingController(text: FormatHelper.input(quantity));

  double get count => FormatHelper.parse(quantity.text) ?? 0;
}

class _OfferFormScreenState extends State<OfferFormScreen> {
  OfferModel? get _old => widget.offer;

  late final _nameArController = TextEditingController(text: _old?.nameAr);
  late final _nameEnController = TextEditingController(text: _old?.nameEn);
  late final _percentController = TextEditingController(
    text: FormatHelper.input(_old?.discountPercent),
  );
  late final _priceController = TextEditingController(
    text: FormatHelper.input(_old?.price),
  );
  late OfferType _type = _old?.type ?? OfferType.percent;
  late bool _isActive = _old?.isActive ?? true;
  late String? _from =
      _old?.startsAt ?? FormatHelper.serverDate(DateTime.now());
  late String? _to =
      _old?.endsAt ??
      FormatHelper.serverDate(DateTime.now().add(const Duration(days: 7)));
  late final List<_ItemDraft> _items = [
    for (final item in _old?.items ?? <OfferItemModel>[])
      _ItemDraft(
        productId: item.productId!,
        name: item.productName ?? '',
        unitName: item.unitName ?? '',
        retailPrice: item.retailPrice ?? 0,
        cost: item.lastPurchaseCost,
        quantity: item.baseQuantity ?? 1,
      ),
  ];

  bool get _isBundle => _type == OfferType.bundle;

  double get _normal => _items.fold(
    0,
    (sum, x) => sum + x.retailPrice * (_isBundle ? x.count : 1),
  );
  double get _offerPrice => _type == OfferType.percent
      ? _normal * (1 - (FormatHelper.parse(_percentController.text) ?? 0) / 100)
      : FormatHelper.parse(_priceController.text) ?? 0;
  // Unknown when one product has no cost yet
  double? get _cost => _items.any((x) => x.cost == null)
      ? null
      : _items.fold(0, (sum, x) => sum! + x.cost! * (_isBundle ? x.count : 1));

  @override
  void dispose() {
    for (final item in _items) {
      item.quantity.dispose();
    }
    _nameArController.dispose();
    _nameEnController.dispose();
    _percentController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _onProduct(PickerItem? picked) {
    if (picked == null) return;
    final product = picked.data as ProductModel;
    final item = _ItemDraft(
      productId: product.id!,
      name: product.name ?? '',
      unitName: product.baseUnitName ?? '',
      retailPrice: product.retailPrice ?? 0,
      cost: product.lastPurchaseCost,
    );
    setState(() {
      if (!_isBundle) _items.clear();
      if (_items.any((x) => x.productId == item.productId)) return;
      _items.add(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    final repository = getIt<OffersRepository>();
    final cost = _cost;
    return AppFormScreen(
      title: _old == null ? 'New offer'.tr() : 'Edit offer'.tr(),
      onSave: () {
        if (_items.length < (_isBundle ? 2 : 1)) {
          CustomToast.show(
            message: _isBundle
                ? 'A bundle needs two products at least'.tr()
                : 'Choose a product'.tr(),
            type: ToastType.error,
          );
          return null;
        }
        final body = OfferRequest(
          nameAr: _nameArController.text.trim(),
          nameEn: _nameEnController.text.trim().isEmpty
              ? null
              : _nameEnController.text.trim(),
          type: _type,
          discountPercent: _type == OfferType.percent
              ? FormatHelper.parse(_percentController.text)
              : null,
          price: _type == OfferType.percent
              ? null
              : FormatHelper.parse(_priceController.text),
          startsAt: _from,
          endsAt: _to,
          isActive: _isActive,
          items: [
            for (final item in _items)
              OfferItemRequest(
                productId: item.productId,
                baseQuantity: _isBundle ? item.count : 1,
              ),
          ],
        );
        return _old == null
            ? repository.addOffer(body)
            : repository.updateOffer(_old!.id!, body);
      },
      children: [
        CustomTextField(
          controller: _nameArController,
          hint: 'Name of the offer'.tr(),
          validator: Validations.normalValidation,
        ),
        CustomTextField(
          controller: _nameEnController,
          hint: 'Name in English (optional)'.tr(),
        ),
        CustomSelectionMenu<OfferType>(
          label: 'Type',
          items: OfferType.values,
          value: _type,
          itemToString: (type) => type.title,
          onChanged: (type) => setState(() {
            _type = type ?? _type;
            if (!_isBundle && _items.length > 1) {
              _items.removeRange(1, _items.length);
            }
          }),
        ),
        if (!_isBundle)
          AppPickerField(
            label: 'Product'.tr(),
            value: _items.firstOrNull?.name,
            isRequired: true,
            loader: Pickers.products,
            onChanged: _onProduct,
          )
        else ...[
          SectionTitle(
            title: 'Products of the bundle'.tr(),
            action: 'Add a product'.tr(),
            onAction: () async => _onProduct(
              await showPickerSheet(
                context: context,
                title: 'Choose a product'.tr(),
                loader: Pickers.products,
              ),
            ),
          ),
          for (final item in _items)
            AppCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 4, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(item.name, style: AppTextStyle.subTitle),
                  ),
                  SizedBox(
                    width: 130,
                    child: AppNumberField(
                      controller: item.quantity,
                      label: 'Quantity'.tr(),
                      suffix: item.unitName,
                      isRequired: true,
                      onChange: (_) => setState(() {}),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppColors.error,
                    ),
                    onPressed: () => setState(() => _items.remove(item)),
                  ),
                ],
              ),
            ),
        ],
        if (_type == OfferType.percent)
          AppNumberField(
            controller: _percentController,
            label: 'Discount percent'.tr(),
            suffix: '%',
            isRequired: true,
            onChange: (_) => setState(() {}),
          )
        else
          AppNumberField(
            controller: _priceController,
            label: _isBundle
                ? 'Price of the bundle'.tr()
                : 'Price in the offer'.tr(),
            suffix: 'EGP'.tr(),
            isRequired: true,
            onChange: (_) => setState(() {}),
          ),
        if (_items.isNotEmpty)
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                InfoLine(
                  label: 'Before'.tr(),
                  value: FormatHelper.money(_normal),
                ),
                InfoLine(
                  label: 'After'.tr(),
                  value: FormatHelper.money(_offerPrice),
                  isBold: true,
                ),
                if (cost != null)
                  InfoLine(label: 'Cost'.tr(), value: FormatHelper.money(cost)),
                if (cost != null && _offerPrice > 0 && _offerPrice < cost)
                  NoteBox(
                    text: 'This offer is below the cost'.tr(),
                    color: AppColors.error,
                    icon: Icons.warning_amber_rounded,
                  ),
              ],
            ),
          ),
        Row(
          children: [
            Expanded(
              child: AppDateField(
                label: 'From'.tr(),
                value: _from,
                lastDate: DateTime.now().add(const Duration(days: 730)),
                onChanged: (date) => setState(() => _from = date),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: AppDateField(
                label: 'Until'.tr(),
                value: _to,
                lastDate: DateTime.now().add(const Duration(days: 730)),
                onChanged: (date) => setState(() => _to = date),
              ),
            ),
          ],
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _isActive,
          title: Text('The offer works'.tr(), style: AppTextStyle.subTitle),
          onChanged: (value) => setState(() => _isActive = value),
        ),
        if (_old != null)
          AppDeleteButton(
            title: '${'Delete'.tr()} ${_old?.name}؟',
            onDelete: () => repository.deleteOffer(_old!.id!),
          ),
      ],
    );
  }
}
