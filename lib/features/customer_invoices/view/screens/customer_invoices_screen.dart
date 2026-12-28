import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/month_bar.dart';
import 'package:bakar_herbs/features/customer_invoices/controller/customer_invoices_cubit.dart';
import 'package:bakar_herbs/features/customer_invoices/data/models/customer_invoice_model.dart';

class CustomerInvoicesScreen extends StatelessWidget {
  const CustomerInvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<CustomerInvoicesCubit, CustomerInvoiceModel>(
      title: 'Customer invoices'.tr(),
      create: () =>
          getIt<CustomerInvoicesCubit>()
            ..filters.addAll(MonthBar.query(DateTime.now())),
      searchHint: 'Search by number or name'.tr(),
      addText: 'New invoice'.tr(),
      emptyTitle: 'No invoices in this month'.tr(),
      onAdd: (context) async {
        await Navigator.pushNamed(context, Routes.customerInvoiceForm);
        return true;
      },
      header: (cubit) =>
          MonthBar(month: cubit.month, onChanged: cubit.setMonth),
      itemBuilder: (context, invoice, cubit) => AppCard(
        onTap: () async {
          await Navigator.pushNamed(
            context,
            Routes.customerInvoiceDetails,
            arguments: invoice.id,
          );
          cubit.getAll();
        },
        child: Column(
          children: [
            InfoLine(
              label: '#${invoice.invoiceNumber} ${invoice.customerName ?? ''}',
              value: FormatHelper.money(invoice.total),
              isBold: true,
            ),
            InfoLine(
              label: FormatHelper.date(invoice.invoiceDate),
              value: invoice.createdByName ?? '',
            ),
          ],
        ),
      ),
    );
  }
}
