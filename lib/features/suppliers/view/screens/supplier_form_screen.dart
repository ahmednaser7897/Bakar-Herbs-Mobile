import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_model.dart';
import 'package:bakar_herbs/features/suppliers/data/repository/suppliers_repository.dart';

class SupplierFormScreen extends StatefulWidget {
  final SupplierModel? supplier;
  const SupplierFormScreen({super.key, this.supplier});

  @override
  State<SupplierFormScreen> createState() => _SupplierFormScreenState();
}

class _SupplierFormScreenState extends State<SupplierFormScreen> {
  late final _nameController = TextEditingController(
    text: widget.supplier?.name,
  );
  late final _phoneController = TextEditingController(
    text: widget.supplier?.phone,
  );
  late final _notesController = TextEditingController(
    text: widget.supplier?.notes,
  );

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String? _text(TextEditingController controller) =>
      controller.text.trim().isEmpty ? null : controller.text.trim();

  @override
  Widget build(BuildContext context) {
    final id = widget.supplier?.id;
    return AppFormScreen(
      title: id == null ? 'New supplier'.tr() : 'Edit supplier'.tr(),
      onSave: () {
        final body = SupplierRequest(
          name: _text(_nameController),
          phone: _text(_phoneController),
          notes: _text(_notesController),
        );
        final repository = getIt<SuppliersRepository>();
        return id == null
            ? repository.addSupplier(body)
            : repository.updateSupplier(id, body);
      },
      children: [
        CustomTextField(
          controller: _nameController,
          hint: 'Name'.tr(),
          validator: Validations.normalValidation,
        ),
        CustomTextField(
          controller: _phoneController,
          hint: 'Mobile number (optional)'.tr(),
          type: TextInputType.phone,
        ),
        CustomTextField(
          controller: _notesController,
          hint: 'Notes (optional)'.tr(),
          max: 4,
          min: 2,
        ),
      ],
    );
  }
}
