import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/expenses/data/models/owner_withdrawal_model.dart';
import 'package:bakar_herbs/features/expenses/data/repository/expenses_repository.dart';

class WithdrawalFormScreen extends StatefulWidget {
  final OwnerWithdrawalModel? item;
  const WithdrawalFormScreen({super.key, this.item});

  @override
  State<WithdrawalFormScreen> createState() => _WithdrawalFormScreenState();
}

class _WithdrawalFormScreenState extends State<WithdrawalFormScreen> {
  late final _amountController = TextEditingController(
    text: FormatHelper.input(widget.item?.amount),
  );
  late final _notesController = TextEditingController(text: widget.item?.notes);
  late String? _date =
      widget.item?.withdrawalDate ?? FormatHelper.serverDate(DateTime.now());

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
      title: 'Withdrawal for the owner'.tr(),
      onSave: () {
        final body = OwnerWithdrawalRequest(
          amount: FormatHelper.parse(_amountController.text),
          withdrawalDate: _date,
          notes: _notesController.text.trim(),
        );
        return id == null
            ? repository.addWithdrawal(body)
            : repository.updateWithdrawal(id, body);
      },
      children: [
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
            title: 'Delete this withdrawal?'.tr(),
            onDelete: () => repository.deleteWithdrawal(id),
          ),
      ],
    );
  }
}
