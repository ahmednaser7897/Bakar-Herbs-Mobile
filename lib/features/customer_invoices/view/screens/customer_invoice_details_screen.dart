import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/customer_invoices/data/enums/price_type.dart';
import 'package:bakar_herbs/features/customer_invoices/data/invoice_pdf.dart';
import 'package:bakar_herbs/features/customer_invoices/data/models/customer_invoice_model.dart';
import 'package:bakar_herbs/features/customer_invoices/data/repository/customer_invoices_repository.dart';
import 'package:bakar_herbs/features/customer_invoices/view/screens/invoice_pdf_screen.dart';
import 'package:bakar_herbs/features/settings/data/models/shop_setting_model.dart';
import 'package:bakar_herbs/features/settings/data/repository/settings_repository.dart';

typedef _InvoicePage = ({CustomerInvoiceModel invoice, ShopSettingModel shop});

class CustomerInvoiceDetailsScreen extends StatelessWidget {
  final int id;
  const CustomerInvoiceDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Customer invoice'.tr()),
      body: AppLoadView<_InvoicePage>(
        request: () => loadTogether(
          [
            getIt<CustomerInvoicesRepository>().getCustomerInvoice(id),
            getIt<SettingsRepository>().getShopSetting(),
          ],
          (data) => (
            invoice: data[0] as CustomerInvoiceModel,
            shop: data[1] as ShopSettingModel,
          ),
        ),
        builder: (context, page, reload) {
          final invoice = page.invoice;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppCard(
                child: Column(
                  children: [
                    Text(
                      FormatHelper.money(invoice.total),
                      style: AppTextStyle.headline.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      '${'Invoice number'.tr()} ${invoice.invoiceNumber} • ${FormatHelper.date(invoice.invoiceDate)}',
                      style: AppTextStyle.body,
                    ),
                    if (invoice.customerName != null)
                      Text(invoice.customerName!, style: AppTextStyle.title),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'View and print'.tr(),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => InvoicePdfScreen(
                            invoice: invoice,
                            shop: page.shop,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomButton(
                      text: 'Share'.tr(),
                      butcolor: AppColors.secondary,
                      onTap: () => InvoicePdf.share(invoice, page.shop),
                    ),
                  ),
                ],
              ),
              SectionTitle(title: 'What the customer took'.tr()),
              AppCard(
                child: Column(
                  children: [
                    for (final line in invoice.items ?? <CustomerLineModel>[])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Column(
                          children: [
                            InfoLine(
                              label: line.itemName ?? '',
                              value: FormatHelper.money(line.lineTotal),
                              isBold: true,
                            ),
                            InfoLine(
                              label:
                                  '${FormatHelper.quantity(line.quantity)} ${line.unitName} × ${FormatHelper.number(line.unitPrice)}',
                              value: line.priceType == PriceType.retail
                                  ? ''
                                  : line.priceType?.title ?? '',
                            ),
                          ],
                        ),
                      ),
                    if ((invoice.discountAmount ?? 0) > 0) ...[
                      const Divider(color: AppColors.borderColor),
                      InfoLine(
                        label: 'Before the discount'.tr(),
                        value: FormatHelper.money(invoice.subtotal),
                      ),
                      InfoLine(
                        label: 'Discount'.tr(),
                        value: FormatHelper.money(invoice.discountAmount),
                        color: AppColors.secondary,
                      ),
                    ],
                  ],
                ),
              ),
              CreatedByLine(
                name: invoice.createdByName,
                date: invoice.createdAt,
              ),
              const SizedBox(height: 16),
              AppDeleteButton(
                title: 'Delete this invoice?'.tr(),
                onDelete: () => getIt<CustomerInvoicesRepository>()
                    .deleteCustomerInvoice(id),
              ),
            ],
          );
        },
      ),
    );
  }
}
