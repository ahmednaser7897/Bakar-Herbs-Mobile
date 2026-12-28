import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/expenses/data/models/worker_model.dart';
import 'package:bakar_herbs/features/expenses/data/repository/expenses_repository.dart';

class WorkerFormScreen extends StatefulWidget {
  final WorkerModel? worker;
  const WorkerFormScreen({super.key, this.worker});

  @override
  State<WorkerFormScreen> createState() => _WorkerFormScreenState();
}

class _WorkerFormScreenState extends State<WorkerFormScreen> {
  late final _nameController = TextEditingController(text: widget.worker?.name);
  late final _salaryController = TextEditingController(
    text: FormatHelper.input(widget.worker?.salary),
  );
  late bool _isActive = widget.worker?.isActive ?? true;

  @override
  void dispose() {
    _nameController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.worker?.id;
    final repository = getIt<ExpensesRepository>();
    return AppFormScreen(
      title: id == null ? 'New worker'.tr() : 'Edit worker'.tr(),
      onSave: () {
        final body = WorkerRequest(
          name: _nameController.text.trim(),
          salary: FormatHelper.parse(_salaryController.text),
          isActive: _isActive,
        );
        return id == null
            ? repository.addWorker(body)
            : repository.updateWorker(id, body);
      },
      children: [
        CustomTextField(
          controller: _nameController,
          hint: 'Name'.tr(),
          validator: Validations.normalValidation,
        ),
        AppNumberField(
          controller: _salaryController,
          label: 'Salary (optional)'.tr(),
          suffix: 'EGP'.tr(),
        ),
        if (id != null) ...[
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _isActive,
            title: Text('Still works here'.tr(), style: AppTextStyle.subTitle),
            onChanged: (value) => setState(() => _isActive = value),
          ),
          AppDeleteButton(
            title: '${'Delete'.tr()} ${widget.worker?.name}؟',
            onDelete: () => repository.deleteWorker(id),
          ),
        ],
      ],
    );
  }
}
