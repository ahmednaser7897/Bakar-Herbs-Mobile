import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/data/pickers.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/expenses/data/models/worker_advance_model.dart';
import 'package:bakar_herbs/features/expenses/data/repository/expenses_repository.dart';

class AdvanceFormScreen extends StatefulWidget {
  final WorkerAdvanceModel? item;
  const AdvanceFormScreen({super.key, this.item});

  @override
  State<AdvanceFormScreen> createState() => _AdvanceFormScreenState();
}

class _AdvanceFormScreenState extends State<AdvanceFormScreen> {
  late final _amountController = TextEditingController(
    text: FormatHelper.input(widget.item?.amount),
  );
  late final _notesController = TextEditingController(text: widget.item?.notes);
  late String? _date =
      widget.item?.advanceDate ?? FormatHelper.serverDate(DateTime.now());
  late int? _workerId = widget.item?.workerId;
  late String? _workerName = widget.item?.workerName;

  @override
  void dispose() {
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.item?.id;
    final repository = getIt<ExpensesRepository>();
    return AppFormScreen(
      title: 'Advance to a worker'.tr(),
      onSave: () {
        final body = WorkerAdvanceRequest(
          workerId: _workerId,
          amount: FormatHelper.parse(_amountController.text),
          advanceDate: _date,
          notes: _notesController.text.trim(),
        );
        return id == null
            ? repository.addAdvance(body)
            : repository.updateAdvance(id, body);
      },
      children: [
        AppPickerField(
          label: 'Worker'.tr(),
          value: _workerName,
          isRequired: true,
          loader: Pickers.workers,
          onAdd: (context) => Navigator.pushNamed(context, Routes.workerForm),
          onChanged: (item) => setState(() {
            _workerId = item?.id;
            _workerName = item?.title;
          }),
        ),
        AppNumberField(
          controller: _amountController,
          label: 'Amount'.tr(),
          suffix: 'EGP'.tr(),
          isRequired: true,
        ),
        AppDateField(
          label: 'Date'.tr(),
          value: _date,
          onChanged: (date) => setState(() => _date = date),
        ),
        CustomTextField(
          controller: _notesController,
          hint: 'Notes (optional)'.tr(),
          max: 3,
        ),
        if (id != null)
          AppDeleteButton(
            title: 'Delete this advance?'.tr(),
            onDelete: () => repository.deleteAdvance(id),
          ),
      ],
    );
  }
}
