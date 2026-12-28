import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_images_field.dart';
import 'package:bakar_herbs/features/componnents/custom_selection_menu.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/lookups/data/enums/unit_type.dart';
import 'package:bakar_herbs/features/lookups/data/models/brand_model.dart';
import 'package:bakar_herbs/features/lookups/data/models/category_model.dart';
import 'package:bakar_herbs/features/lookups/data/models/expense_type_model.dart';
import 'package:bakar_herbs/features/lookups/data/models/lookup_data.dart';
import 'package:bakar_herbs/features/lookups/data/models/unit_model.dart';
import 'package:bakar_herbs/features/lookups/data/repository/lookups_repository.dart';

// One form for the four small lists: they differ only in a field or two
class LookupFormScreen extends StatefulWidget {
  final LookupType type;
  final LookupData? item;
  const LookupFormScreen({super.key, required this.type, this.item});

  @override
  State<LookupFormScreen> createState() => _LookupFormScreenState();
}

class _LookupFormScreenState extends State<LookupFormScreen> {
  late final _nameArController = TextEditingController(
    text: widget.item?.nameAr,
  );
  late final _nameEnController = TextEditingController(
    text: widget.item?.nameEn,
  );
  late final _descriptionController = TextEditingController(
    text: widget.item?.description,
  );
  late String? _image = widget.item?.imageUrl;
  late UnitType _unitType = widget.item?.unitType ?? UnitType.weight;

  bool get _hasImage =>
      widget.type == LookupType.category || widget.type == LookupType.brand;

  @override
  void dispose() {
    _nameArController.dispose();
    _nameEnController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String? _text(TextEditingController controller) =>
      controller.text.trim().isEmpty ? null : controller.text.trim();

  ApiResult<dynamic> _save() {
    final repository = getIt<LookupsRepository>();
    final id = widget.item?.id;
    final nameAr = _text(_nameArController);
    final nameEn = _text(_nameEnController);
    final description = _text(_descriptionController);
    switch (widget.type) {
      case LookupType.category:
        final body = CategoryRequest(
          nameAr: nameAr,
          nameEn: nameEn,
          description: description,
          imageUrl: _image,
        );
        return id == null
            ? repository.addCategory(body)
            : repository.updateCategory(id, body);
      case LookupType.brand:
        final body = BrandRequest(
          nameAr: nameAr,
          nameEn: nameEn,
          description: description,
          imageUrl: _image,
        );
        return id == null
            ? repository.addBrand(body)
            : repository.updateBrand(id, body);
      case LookupType.unit:
        final body = UnitRequest(
          nameAr: nameAr,
          nameEn: nameEn,
          type: _unitType,
        );
        return id == null
            ? repository.addUnit(body)
            : repository.updateUnit(id, body);
      case LookupType.expenseType:
        final body = ExpenseTypeRequest(nameAr: nameAr, nameEn: nameEn);
        return id == null
            ? repository.addExpenseType(body)
            : repository.updateExpenseType(id, body);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = switch (widget.type) {
      LookupType.category => 'Category'.tr(),
      LookupType.brand => 'Brand'.tr(),
      LookupType.unit => 'Unit'.tr(),
      LookupType.expenseType => 'Expense type'.tr(),
    };
    return AppFormScreen(
      title: title,
      onSave: _save,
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
        if (_hasImage) ...[
          CustomTextField(
            controller: _descriptionController,
            hint: 'Description (optional)'.tr(),
            max: 4,
            min: 2,
          ),
          AppImagesField(
            label: 'Image (optional)'.tr(),
            max: 1,
            images: [?_image],
            onChanged: (images) => setState(() => _image = images.firstOrNull),
          ),
        ],
        if (widget.type == LookupType.unit)
          CustomSelectionMenu<UnitType>(
            label: 'Type',
            items: UnitType.values,
            value: _unitType,
            itemToString: (type) => type.title,
            onChanged: (type) => setState(() => _unitType = type ?? _unitType),
          ),
      ],
    );
  }
}
