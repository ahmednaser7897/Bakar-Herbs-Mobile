import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/pickers.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/componnents/custom_selection_menu.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/shortages/data/enums/shortage_type.dart';
import 'package:bakar_herbs/features/shortages/data/models/shortage_model.dart';
import 'package:bakar_herbs/features/shortages/data/repository/shortages_repository.dart';

class ShortageFormScreen extends StatefulWidget {
  final ShortageModel? shortage;
  const ShortageFormScreen({super.key, this.shortage});

  @override
  State<ShortageFormScreen> createState() => _ShortageFormScreenState();
}

class _ShortageFormScreenState extends State<ShortageFormScreen> {
  ShortageModel? get _old => widget.shortage;

  late ShortageType _type = _old?.type ?? ShortageType.lowStock;
  late final _itemController = TextEditingController(text: _old?.itemName);
  late final _quantityController = TextEditingController(
    text: FormatHelper.input(_old?.quantity),
  );
  late final _notesController = TextEditingController(text: _old?.notes);
  late int? _productId = _old?.productId;
  late String? _productName = _old?.productId == null ? null : _old?.name;
  late int? _unitId = _old?.unitId;
  late String? _unitName = _old?.unitName;
  late int? _supplierId = _old?.supplierId;
  late String? _supplierName = _old?.supplierName;

  @override
  void dispose() {
    _itemController.dispose();
    _quantityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repository = getIt<ShortagesRepository>();
    final isNew = _type == ShortageType.newItem;
    return AppFormScreen(
      title: 'Shortage'.tr(),
      onSave: () {
        final body = ShortageRequest(
          type: _type,
          productId: isNew ? null : _productId,
          itemName: isNew ? _itemController.text.trim() : null,
          quantity: FormatHelper.parse(_quantityController.text),
          unitId: _unitId,
          supplierId: _supplierId,
          notes: _notesController.text.trim(),
        );
        return _old == null
            ? repository.addShortage(body)
            : repository.updateShortage(_old!.id!, body);
      },
      children: [
        CustomSelectionMenu<ShortageType>(
          label: 'Type',
          items: ShortageType.values,
          value: _type,
          itemToString: (type) => type.title,
          onChanged: (type) => setState(() => _type = type ?? _type),
        ),
        if (isNew)
          CustomTextField(
            controller: _itemController,
            hint: 'What is missing?'.tr(),
            validator: Validations.normalValidation,
          )
        else
          AppPickerField(
            label: 'Product'.tr(),
            value: _productName,
            isRequired: true,
            loader: Pickers.products,
            onChanged: (item) => setState(() {
              _productId = item?.id;
              _productName = item?.title;
              _unitId = item?.data.baseUnitId;
              _unitName = item?.data.baseUnitName;
            }),
          ),
        AppNumberField(
          controller: _quantityController,
          label: 'Quantity (optional)'.tr(),
        ),
        AppPickerField(
          label: 'Unit (optional)'.tr(),
          value: _unitName,
          loader: Pickers.units,
          onChanged: (item) => setState(() {
            _unitId = item?.id;
            _unitName = item?.title;
          }),
        ),
        AppPickerField(
          label: 'Supplier (optional)'.tr(),
          value: _supplierName,
          loader: Pickers.suppliers,
          onAdd: (context) => Navigator.pushNamed(context, Routes.supplierForm),
          onChanged: (item) => setState(() {
            _supplierId = item?.id;
            _supplierName = item?.title;
          }),
        ),
        CustomTextField(
          controller: _notesController,
          hint: 'Notes (optional)'.tr(),
        ),
        if (_old != null)
          AppDeleteButton(
            title: '${'Delete'.tr()} ${_old?.name}؟',
            onDelete: () => repository.deleteShortage(_old!.id!),
          ),
      ],
    );
  }
}
