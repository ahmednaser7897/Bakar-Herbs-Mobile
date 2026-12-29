import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/pickers.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_images_field.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/componnents/custom_drop_down.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/lookups/data/models/lookup_data.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';
import 'package:bakar_herbs/features/products/data/repository/products_repository.dart';
import 'package:bakar_herbs/features/products/view/widgets/profit_lines.dart';

class ProductFormScreen extends StatefulWidget {
  final ProductModel? product;
  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

// A pack while it is written: "carton = 10 of box"
class _PackDraft {
  int? id;
  int? unitId;
  String? unitName;
  int? smallerIndex;
  final TextEditingController quantity;
  final TextEditingController wholesale;
  _PackDraft({
    this.id,
    this.unitId,
    this.unitName,
    this.smallerIndex,
    double? quantity,
    double? wholesale,
  }) : quantity = TextEditingController(text: FormatHelper.input(quantity)),
       wholesale = TextEditingController(text: FormatHelper.input(wholesale));
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  ProductModel? get _old => widget.product;

  late final _nameArController = TextEditingController(text: _old?.nameAr);
  late final _nameEnController = TextEditingController(text: _old?.nameEn);
  late final _descriptionController = TextEditingController(
    text: _old?.description,
  );
  late final _costController = TextEditingController(
    text: FormatHelper.input(_old?.lastPurchaseCost),
  );
  late final _retailController = TextEditingController(
    text: FormatHelper.input(_old?.retailPrice),
  );
  late final _wholesaleController = TextEditingController(
    text: FormatHelper.input(_old?.wholesalePrice),
  );
  late final _minQtyController = TextEditingController(
    text: FormatHelper.input(_old?.wholesaleMinQty),
  );

  late int? _categoryId = _old?.categoryId;
  late String? _categoryName = _old?.categoryName;
  late int? _brandId = _old?.brandId;
  late String? _brandName = _old?.brandName;
  late int? _supplierId = _old?.supplierId;
  late String? _supplierName = _old?.supplierName;
  late int? _unitId = _old?.baseUnitId;
  late String? _unitName = _old?.baseUnitName;
  late List<String> _images = _old?.imageUrls ?? [];
  late final List<_PackDraft> _packs = [
    for (final pack in _old?.packs ?? <ProductPackModel>[])
      _PackDraft(
        id: pack.id,
        unitId: pack.unitId,
        unitName: pack.unitName,
        smallerIndex: pack.smallerIndex,
        quantity: pack.qtyOfSmaller,
        wholesale: _oldWholesale(pack),
      ),
  ];

  // A product saved with a wholesale price per unit shows it on its first pack
  double? _oldWholesale(ProductPackModel pack) {
    if (pack.hasOwnWholesalePrice == true) return pack.wholesalePrice;
    final price = _old!.wholesalePrice;
    final isFirst = pack == _old!.packs!.first;
    return isFirst && price != null && _old!.wholesalePacks.isEmpty
        ? price * pack.baseQuantity!
        : null;
  }

  // How many units are in a pack, counting the packs inside it
  double? _baseQuantity(_PackDraft pack) {
    final quantity = FormatHelper.parse(pack.quantity.text);
    if (quantity == null || quantity <= 0) return null;
    if (pack.smallerIndex == null) return quantity;
    final smaller = _baseQuantity(_packs[pack.smallerIndex!]);
    return smaller == null ? null : quantity * smaller;
  }

  List<WholesaleLine> _wholesale() {
    if (_packs.isEmpty) {
      final price = FormatHelper.parse(_wholesaleController.text);
      return [if (price != null) (pack: null, quantity: 1, price: price)];
    }
    return [
      for (final pack in _packs)
        if (_baseQuantity(pack) case final quantity?)
          if (FormatHelper.parse(pack.wholesale.text) case final price?)
            (pack: pack.unitName ?? '', quantity: quantity, price: price),
    ];
  }

  @override
  void dispose() {
    for (final controller in [
      _nameArController,
      _nameEnController,
      _descriptionController,
      _costController,
      _retailController,
      _wholesaleController,
      _minQtyController,
      ..._packs.expand((x) => [x.quantity, x.wholesale]),
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  String? _text(TextEditingController controller) =>
      controller.text.trim().isEmpty ? null : controller.text.trim();

  ProductRequest _body() => ProductRequest(
    nameAr: _text(_nameArController),
    nameEn: _text(_nameEnController),
    description: _text(_descriptionController),
    categoryId: _categoryId,
    brandId: _brandId,
    supplierId: _supplierId,
    baseUnitId: _unitId,
    lastPurchaseCost: FormatHelper.parse(_costController.text),
    retailPrice: FormatHelper.parse(_retailController.text),
    // With packs, the wholesale price is the one of the pack
    wholesalePrice: _packs.isEmpty
        ? FormatHelper.parse(_wholesaleController.text)
        : null,
    wholesaleMinQty: _packs.isEmpty
        ? FormatHelper.parse(_minQtyController.text)
        : null,
    isActive: _old?.isActive ?? true,
    imageUrls: _images,
    packs: [
      for (final pack in _packs)
        ProductPackRequest(
          id: pack.id,
          unitId: pack.unitId,
          qtyOfSmaller: FormatHelper.parse(pack.quantity.text),
          smallerIndex: pack.smallerIndex,
          wholesalePrice: FormatHelper.parse(pack.wholesale.text),
        ),
    ],
  );

  Future<dynamic> _addLookup(BuildContext context, LookupType type) =>
      Navigator.pushNamed(
        context,
        Routes.lookupForm,
        arguments: {'type': type},
      );

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: _old == null ? 'New product'.tr() : 'Edit product'.tr(),
      onSave: () {
        if (_packs.any((x) => x.unitId == null)) {
          CustomToast.show(
            message: 'Choose the unit of every pack'.tr(),
            type: ToastType.error,
          );
          return null;
        }
        final repository = getIt<ProductsRepository>();
        return _old == null
            ? repository.addProduct(_body())
            : repository.updateProduct(_old!.id!, _body());
      },
      children: [
        CustomTextField(
          controller: _nameArController,
          hint: 'Name in Arabic'.tr(),
          validator: Validations.normalValidation,
        ),
        CustomTextField(
          controller: _nameEnController,
          hint: 'Name in English (optional)'.tr(),
        ),
        AppPickerField(
          label: 'Category'.tr(),
          value: _categoryName,
          isRequired: true,
          loader: Pickers.categories,
          onAdd: (context) => _addLookup(context, LookupType.category),
          onChanged: (item) => setState(() {
            _categoryId = item?.id;
            _categoryName = item?.title;
          }),
        ),
        AppPickerField(
          label: 'It is sold by'.tr(),
          value: _unitName,
          isRequired: true,
          loader: Pickers.units,
          onAdd: (context) => _addLookup(context, LookupType.unit),
          onChanged: (item) => setState(() {
            _unitId = item?.id;
            _unitName = item?.title;
          }),
        ),
        SectionTitle(
          title: _unitName == null
              ? 'Prices'.tr()
              : '${'Prices for one'.tr()} $_unitName',
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppNumberField(
                controller: _costController,
                label: 'Purchase cost'.tr(),
                onChange: (_) => setState(() {}),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: AppNumberField(
                controller: _retailController,
                label: 'Retail price'.tr(),
                isRequired: true,
                onChange: (_) => setState(() {}),
              ),
            ),
          ],
        ),
        if (_packs.isEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppNumberField(
                  controller: _wholesaleController,
                  label: 'Wholesale price'.tr(),
                  onChange: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppNumberField(
                  controller: _minQtyController,
                  label: 'Wholesale from'.tr(),
                  suffix: _unitName,
                ),
              ),
            ],
          ),
        SectionTitle(
          title: 'Packs (optional)'.tr(),
          action: 'Add a pack'.tr(),
          onAction: () => setState(() => _packs.add(_PackDraft())),
        ),
        for (final (index, pack) in _packs.indexed) _packCard(index, pack),
        ProfitLines(
          unit: _unitName ?? '',
          cost: FormatHelper.parse(_costController.text),
          retail: FormatHelper.parse(_retailController.text),
          wholesale: _wholesale(),
        ),
        SectionTitle(title: 'More details (optional)'.tr()),
        AppPickerField(
          label: 'Brand'.tr(),
          value: _brandName,
          loader: Pickers.brands,
          onAdd: (context) => _addLookup(context, LookupType.brand),
          onChanged: (item) => setState(() {
            _brandId = item?.id;
            _brandName = item?.title;
          }),
        ),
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
        CustomTextField(
          controller: _descriptionController,
          hint: 'Description (optional)'.tr(),
          max: 4,
          min: 2,
        ),
        AppImagesField(
          label: 'Images'.tr(),
          images: _images,
          onChanged: (images) => setState(() => _images = images),
        ),
      ],
    );
  }

  // Only the last pack can be removed, because the bigger ones count on it
  Widget _packCard(int index, _PackDraft pack) {
    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: AppPickerField(
                  label: 'Pack'.tr(),
                  value: pack.unitName,
                  isRequired: true,
                  loader: Pickers.units,
                  onAdd: (context) => _addLookup(context, LookupType.unit),
                  onChanged: (item) => setState(() {
                    pack
                      ..unitId = item?.id
                      ..unitName = item?.title;
                  }),
                ),
              ),
              if (index == _packs.length - 1)
                IconButton(
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.error,
                  ),
                  onPressed: () => setState(() => _packs.removeLast()),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AppNumberField(
                  controller: pack.quantity,
                  label: 'Contains'.tr(),
                  isRequired: true,
                  onChange: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CustomDropDownMenu(
                  label: 'Of'.tr(),
                  value: pack.smallerIndex ?? -1,
                  items: [
                    DropdownMenuItem(value: -1, child: Text(_unitName ?? '-')),
                    for (var i = 0; i < index; i++)
                      DropdownMenuItem(
                        value: i,
                        child: Text(_packs[i].unitName ?? '-'),
                      ),
                  ],
                  onChanged: (value) => setState(
                    () => pack.smallerIndex = value == -1 ? null : value,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          AppNumberField(
            controller: pack.wholesale,
            label: pack.unitName == null
                ? 'Wholesale price'.tr()
                : '${'Wholesale price of one'.tr()} ${pack.unitName}',
            suffix: 'EGP'.tr(),
            onChange: (_) => setState(() {}),
          ),
        ],
      ),
    );
  }
}
