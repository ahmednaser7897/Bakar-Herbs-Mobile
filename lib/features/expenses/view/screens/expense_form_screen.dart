import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/pickers.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/expenses/data/models/expense_model.dart';
import 'package:bakar_herbs/features/expenses/data/models/worker_model.dart';
import 'package:bakar_herbs/features/expenses/data/repository/expenses_repository.dart';
import 'package:bakar_herbs/features/lookups/data/models/lookup_data.dart';

class ExpenseFormScreen extends StatefulWidget {
  final ExpenseModel? expense;
  const ExpenseFormScreen({super.key, this.expense});

  @override
  State<ExpenseFormScreen> createState() => _ExpenseFormScreenState();
}

class _ExpenseFormScreenState extends State<ExpenseFormScreen> {
  ExpenseModel? get _old => widget.expense;

  late final _amountController = TextEditingController(
    text: FormatHelper.input(_old?.amount),
  );
  late final _deductedController = TextEditingController(
    text: (_old?.advanceDeducted ?? 0) == 0
        ? ''
        : FormatHelper.input(_old?.advanceDeducted),
  );
  late final _notesController = TextEditingController(text: _old?.notes);
  late int? _typeId = _old?.expenseTypeId;
  late String? _typeName = _old?.expenseTypeName;
  late int? _workerId = _old?.workerId;
  late String? _workerName = _old?.workerName;
  WorkerModel? _worker;
  late String? _date =
      _old?.expenseDate ?? FormatHelper.serverDate(DateTime.now());

  double get _net =>
      (FormatHelper.parse(_amountController.text) ?? 0) -
      (FormatHelper.parse(_deductedController.text) ?? 0);

  @override
  void dispose() {
    _amountController.dispose();
    _deductedController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _onWorker(PickerItem? item) {
    _worker = item?.data;
    _workerId = item?.id;
    _workerName = item?.title;
    if (_worker?.salary != null && _amountController.text.isEmpty) {
      _amountController.text = FormatHelper.input(_worker!.salary);
    }
    if (item == null) _deductedController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final repository = getIt<ExpensesRepository>();
    final advances = _worker?.advancesRemaining ?? 0;
    return AppFormScreen(
      title: 'Expense'.tr(),
      onSave: () {
        final body = ExpenseRequest(
          expenseTypeId: _typeId,
          amount: FormatHelper.parse(_amountController.text),
          expenseDate: _date,
          workerId: _workerId,
          advanceDeducted: _workerId == null
              ? 0
              : FormatHelper.parse(_deductedController.text) ?? 0,
          notes: _notesController.text.trim(),
        );
        return _old == null
            ? repository.addExpense(body)
            : repository.updateExpense(_old!.id!, body);
      },
      children: [
        AppPickerField(
          label: 'Expense type'.tr(),
          value: _typeName,
          isRequired: true,
          loader: Pickers.expenseTypes,
          onAdd: (context) => Navigator.pushNamed(
            context,
            Routes.lookupForm,
            arguments: {'type': LookupType.expenseType},
          ),
          onChanged: (item) => setState(() {
            _typeId = item?.id;
            _typeName = item?.title;
          }),
        ),
        AppPickerField(
          label: 'Worker, for a salary (optional)'.tr(),
          value: _workerName,
          loader: Pickers.workers,
          onAdd: (context) => Navigator.pushNamed(context, Routes.workerForm),
          onChanged: _onWorker,
        ),
        AppNumberField(
          controller: _amountController,
          label: _workerId == null ? 'Amount'.tr() : 'The whole salary'.tr(),
          suffix: 'EGP'.tr(),
          isRequired: true,
          onChange: (_) => setState(() {}),
        ),
        if (_workerId != null) ...[
          if (advances > 0)
            NoteBox(
              text:
                  '${'Advances not deducted yet'.tr()}: ${FormatHelper.money(advances)}',
            ),
          AppNumberField(
            controller: _deductedController,
            label: 'Taken off the advances'.tr(),
            suffix: 'EGP'.tr(),
            onChange: (_) => setState(() {}),
          ),
          InfoLine(
            label: 'The worker receives'.tr(),
            value: FormatHelper.money(_net),
            isBold: true,
          ),
        ],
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
        if (_old != null)
          AppDeleteButton(
            title: 'Delete this expense?'.tr(),
            onDelete: () => repository.deleteExpense(_old!.id!),
          ),
      ],
    );
  }
}
