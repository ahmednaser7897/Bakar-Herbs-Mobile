import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_date_field.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/loading_widget.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/daily_sales/data/models/daily_sale_model.dart';
import 'package:bakar_herbs/features/daily_sales/data/repository/daily_sales_repository.dart';

// One row for each day: opening a day that is written shows it to be changed
class DailySaleFormScreen extends StatefulWidget {
  final String? date;
  const DailySaleFormScreen({super.key, this.date});

  @override
  State<DailySaleFormScreen> createState() => _DailySaleFormScreenState();
}

class _DailySaleFormScreenState extends State<DailySaleFormScreen> {
  final _cashController = TextEditingController();
  final _walletController = TextEditingController();
  final _instapayController = TextEditingController();
  final _notesController = TextEditingController();
  late String _date = widget.date ?? FormatHelper.serverDate(DateTime.now());
  int? _id;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadDay();
  }

  @override
  void dispose() {
    _cashController.dispose();
    _walletController.dispose();
    _instapayController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadDay() async {
    final date = _date;
    setState(() => _isLoading = true);
    final result = await getIt<DailySalesRepository>().getDailySales({
      'from': date,
      'to': date,
    });
    // Another day may have been chosen while this one was loading
    if (!mounted || date != _date) return;
    final sale = result.fold<DailySaleModel?>((l) {
      CustomToast.show(message: l.message, type: ToastType.error);
      return null;
    }, (r) => r.data?.firstOrNull);
    setState(() {
      _isLoading = false;
      _id = sale?.id;
      _cashController.text = FormatHelper.input(sale?.cashAmount);
      _walletController.text = FormatHelper.input(sale?.walletAmount);
      _instapayController.text = FormatHelper.input(sale?.instapayAmount);
      _notesController.text = sale?.notes ?? '';
    });
  }

  double _value(TextEditingController controller) =>
      FormatHelper.parse(controller.text) ?? 0;

  double get _total =>
      _value(_cashController) +
      _value(_walletController) +
      _value(_instapayController);

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: "Day's sales".tr(),
      footer: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: InfoLine(
          label: 'Total of the day'.tr(),
          value: FormatHelper.money(_total),
          isBold: true,
        ),
      ),
      onSave: () {
        if (_isLoading) return null;
        return getIt<DailySalesRepository>().addDailySale(
          DailySaleRequest(
            saleDate: _date,
            cashAmount: _value(_cashController),
            walletAmount: _value(_walletController),
            instapayAmount: _value(_instapayController),
            notes: _notesController.text.trim(),
          ),
        );
      },
      children: [
        AppDateField(
          label: 'Day'.tr(),
          value: _date,
          onChanged: (date) {
            _date = date ?? _date;
            _loadDay();
          },
        ),
        if (_isLoading)
          const Center(child: LoaderWidget(size: 30))
        else ...[
          if (_id != null)
            NoteBox(text: 'This day is written. Saving changes it.'.tr()),
          for (final (label, controller) in [
            ('Cash', _cashController),
            ('Wallet', _walletController),
            ('Instapay', _instapayController),
          ])
            AppNumberField(
              controller: controller,
              label: label.tr(),
              suffix: 'EGP'.tr(),
              onChange: (_) => setState(() {}),
            ),
          CustomTextField(
            controller: _notesController,
            hint: 'Notes (optional)'.tr(),
          ),
          if (_id != null)
            AppDeleteButton(
              title: 'Delete the sales of this day?'.tr(),
              onDelete: () =>
                  getIt<DailySalesRepository>().deleteDailySale(_id!),
            ),
        ],
      ],
    );
  }
}
