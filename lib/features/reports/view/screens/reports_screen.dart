import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/month_bar.dart';
import 'package:bakar_herbs/features/reports/data/models/report_model.dart';
import 'package:bakar_herbs/features/reports/data/repository/reports_repository.dart';

typedef _ReportPage = ({
  SummaryModel summary,
  List<PeriodRowModel> days,
  List<SupplierReportModel> suppliers,
  List<WorkerReportModel> workers,
});

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  DateTime _month = DateTime.now();

  ApiResult<_ReportPage> _load() {
    final repository = getIt<ReportsRepository>();
    final query = MonthBar.query(_month);
    return loadTogether(
      [
        repository.getSummary(query),
        repository.getPeriods(query),
        repository.getSuppliersReport(query),
        repository.getWorkersReport(query),
      ],
      (data) => (
        summary: data[0] as SummaryModel,
        days: data[1] as List<PeriodRowModel>? ?? [],
        suppliers: data[2] as List<SupplierReportModel>? ?? [],
        workers: data[3] as List<WorkerReportModel>? ?? [],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Reports'.tr()),
      body: Column(
        children: [
          MonthBar(
            month: _month,
            onChanged: (month) => setState(() => _month = month),
          ),
          Expanded(
            child: AppLoadView<_ReportPage>(
              // Another month is another request
              key: ValueKey(_month),
              request: _load,
              builder: (context, page, reload) => _content(context, page),
            ),
          ),
        ],
      ),
    );
  }

  Widget _content(BuildContext context, _ReportPage page) {
    final summary = page.summary;
    final profit = summary.profit ?? 0;
    final days = page.days
        .where(
          (x) =>
              x.sales != 0 ||
              x.purchases != 0 ||
              x.returns != 0 ||
              x.expenses != 0,
        )
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppCard(
          child: Column(
            children: [
              InfoLine(
                label: 'Sales'.tr(),
                value: FormatHelper.money(summary.sales),
              ),
              InfoLine(
                label: 'Purchases'.tr(),
                value: '- ${FormatHelper.money(summary.purchases)}',
              ),
              if ((summary.returns ?? 0) > 0)
                InfoLine(
                  label: 'Returns to suppliers'.tr(),
                  value: '+ ${FormatHelper.money(summary.returns)}',
                ),
              InfoLine(
                label: 'Expenses'.tr(),
                value: '- ${FormatHelper.money(summary.expenses)}',
              ),
              const Divider(color: AppColors.borderColor),
              InfoLine(
                label: 'Estimated profit'.tr(),
                value: FormatHelper.money(profit),
                color: profit < 0 ? AppColors.error : AppColors.green,
                isBold: true,
              ),
              Text(
                'It is an estimate, because what is left in the shop is not counted.'
                    .tr(),
                style: AppTextStyle.smallBody,
              ),
            ],
          ),
        ),
        SectionTitle(title: 'Sales by payment method'.tr()),
        AppCard(
          child: Column(
            children: [
              _ShareBar(
                label: 'Cash'.tr(),
                value: summary.salesCash,
                total: summary.sales,
                color: AppColors.primary,
              ),
              _ShareBar(
                label: 'Wallet'.tr(),
                value: summary.salesWallet,
                total: summary.sales,
                color: AppColors.secondary,
              ),
              _ShareBar(
                label: 'Instapay'.tr(),
                value: summary.salesInstapay,
                total: summary.sales,
                color: AppColors.gold,
              ),
            ],
          ),
        ),
        if ((summary.expensesByType ?? []).isNotEmpty) ...[
          SectionTitle(title: 'Expenses by type'.tr()),
          AppCard(
            child: Column(
              children: [
                for (final type in summary.expensesByType!)
                  _ShareBar(
                    label: type.name ?? '',
                    value: type.amount,
                    total: summary.expenses,
                    color: AppColors.orange,
                  ),
              ],
            ),
          ),
        ],
        SectionTitle(title: 'Money that does not change the profit'.tr()),
        AppCard(
          child: Column(
            children: [
              InfoLine(
                label: "Owner's withdrawals".tr(),
                value: FormatHelper.money(summary.withdrawals),
              ),
              InfoLine(
                label: "Workers' advances".tr(),
                value: FormatHelper.money(summary.advances),
              ),
              InfoLine(
                label: 'Paid to suppliers'.tr(),
                value: FormatHelper.money(summary.supplierPayments),
              ),
            ],
          ),
        ),
        if (page.suppliers.isNotEmpty) ...[
          SectionTitle(title: 'Suppliers'.tr()),
          for (final supplier in page.suppliers)
            AppCard(
              onTap: () => Navigator.pushNamed(
                context,
                Routes.supplierDetails,
                arguments: supplier.supplierId,
              ),
              child: Column(
                children: [
                  InfoLine(
                    label: supplier.supplierName ?? '',
                    value:
                        '${'Remaining'.tr()} ${FormatHelper.money(supplier.remaining)}',
                    color: AppColors.burgundy,
                    isBold: true,
                  ),
                  InfoLine(
                    label:
                        '${'Orders'.tr()} ${FormatHelper.number(supplier.purchases)}',
                    value:
                        '${'Paid'.tr()} ${FormatHelper.number(supplier.paid)}',
                  ),
                ],
              ),
            ),
        ],
        if (page.workers.isNotEmpty) ...[
          SectionTitle(title: 'Workers'.tr()),
          for (final worker in page.workers)
            AppCard(
              child: Column(
                children: [
                  InfoLine(
                    label: worker.workerName ?? '',
                    value:
                        '${'Salaries'.tr()} ${FormatHelper.money(worker.salaries)}',
                    isBold: true,
                  ),
                  InfoLine(
                    label:
                        '${'Advances'.tr()} ${FormatHelper.number(worker.advances)}',
                    value:
                        '${'Not deducted yet'.tr()} ${FormatHelper.number(worker.advancesRemaining)}',
                  ),
                ],
              ),
            ),
        ],
        if (days.isNotEmpty) ...[
          SectionTitle(title: 'Day by day'.tr()),
          for (final day in days.reversed)
            AppCard(
              child: Column(
                children: [
                  InfoLine(
                    label: FormatHelper.date(day.date),
                    value: FormatHelper.money(day.sales),
                    isBold: true,
                  ),
                  InfoLine(
                    label:
                        '${'Purchases'.tr()} ${FormatHelper.number(day.purchases)}',
                    value:
                        '${'Expenses'.tr()} ${FormatHelper.number(day.expenses)}',
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

// A name, its amount, and a bar for its share of the total
class _ShareBar extends StatelessWidget {
  final String label;
  final double? value;
  final double? total;
  final Color color;
  const _ShareBar({
    required this.label,
    required this.value,
    required this.total,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final share = (total ?? 0) == 0 ? 0.0 : (value ?? 0) / total!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        children: [
          InfoLine(
            label: '$label (${(share * 100).round()}%)',
            value: FormatHelper.money(value),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: share.clamp(0, 1),
              minHeight: 8,
              color: color,
              backgroundColor: AppColors.backGround3,
            ),
          ),
        ],
      ),
    );
  }
}
