import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/app_network_image.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_return_model.dart';
import 'package:bakar_herbs/features/purchases/data/repository/purchases_repository.dart';
import 'package:bakar_herbs/features/purchases/view/widgets/purchase_line_tile.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_payment_model.dart';
import 'package:bakar_herbs/features/suppliers/data/repository/suppliers_repository.dart';
import 'package:bakar_herbs/features/suppliers/view/widgets/payment_tile.dart';

typedef _InvoicePage = ({
  PurchaseInvoiceModel invoice,
  List<SupplierPaymentModel> payments,
  List<PurchaseReturnModel> returns,
});

class PurchaseInvoiceDetailsScreen extends StatelessWidget {
  final int id;
  const PurchaseInvoiceDetailsScreen({super.key, required this.id});

  ApiResult<_InvoicePage> _load() => loadTogether(
    [
      getIt<PurchasesRepository>().getPurchaseInvoice(id),
      getIt<SuppliersRepository>().getPayments({'purchaseInvoiceId': id}),
      getIt<PurchasesRepository>().getPurchaseReturns({
        'purchaseInvoiceId': id,
      }),
    ],
    (data) => (
      invoice: data[0] as PurchaseInvoiceModel,
      payments: data[1] as List<SupplierPaymentModel>? ?? [],
      returns: data[2] as List<PurchaseReturnModel>? ?? [],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Purchase order'.tr()),
      body: AppLoadView<_InvoicePage>(
        request: _load,
        builder: (context, page, reload) {
          final invoice = page.invoice;
          Future<void> open(String route, [Object? arguments]) async {
            await Navigator.pushNamed(context, route, arguments: arguments);
            reload();
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                invoice.supplierName ?? 'Without a supplier'.tr(),
                style: AppTextStyle.subHeadline,
              ),
              Text(
                FormatHelper.date(invoice.invoiceDate),
                style: AppTextStyle.body,
              ),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  children: [
                    if ((invoice.discountAmount ?? 0) > 0)
                      InfoLine(
                        label: 'Discount'.tr(),
                        value: FormatHelper.money(invoice.discountAmount),
                        color: AppColors.secondary,
                      ),
                    InfoLine(
                      label: 'Total'.tr(),
                      value: FormatHelper.money(invoice.total),
                      isBold: true,
                    ),
                    InfoLine(
                      label: 'Paid'.tr(),
                      value: FormatHelper.money(invoice.paidAmount),
                    ),
                    if ((invoice.returnedAmount ?? 0) > 0)
                      InfoLine(
                        label: 'Returns'.tr(),
                        value: FormatHelper.money(invoice.returnedAmount),
                      ),
                    if ((invoice.refundedAmount ?? 0) > 0)
                      InfoLine(
                        label: 'Money that came back'.tr(),
                        value: FormatHelper.money(invoice.refundedAmount),
                      ),
                    const Divider(color: AppColors.borderColor),
                    InfoLine(
                      label: 'Remaining'.tr(),
                      value: FormatHelper.money(invoice.remaining),
                      color: AppColors.burgundy,
                      isBold: true,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  if ((invoice.remaining ?? 0) > 0) ...[
                    Expanded(
                      child: CustomButton(
                        text: 'Pay'.tr(),
                        onTap: () => open(Routes.paymentForm, {
                          'supplierId': invoice.supplierId,
                          'supplierName': invoice.supplierName,
                          'purchaseInvoiceId': invoice.id,
                          'purchaseInvoiceDate': invoice.invoiceDate,
                          'remaining': invoice.remaining,
                        }),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: CustomButton(
                      text: 'Edit'.tr(),
                      butcolor: AppColors.secondary,
                      onTap: () => open(Routes.purchaseInvoiceForm, {
                        'invoice': invoice,
                      }),
                    ),
                  ),
                ],
              ),
              if ((invoice.items ?? []).isNotEmpty) ...[
                SectionTitle(
                  title: 'Products'.tr(),
                  action: 'Return some of it'.tr(),
                  onAction: () =>
                      open(Routes.purchaseReturnForm, {'invoice': invoice}),
                ),
                for (final line in invoice.items!)
                  PurchaseLineTile(
                    line: line,
                    onTap: () => open(Routes.productDetails, line.productId),
                  ),
              ],
              if ((invoice.imageUrls ?? []).isNotEmpty) ...[
                SectionTitle(title: 'Pictures of the paper invoice'.tr()),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final image in invoice.imageUrls!)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: AppNetworkImage(
                          uri: ApiUrls.getImageLink(image),
                          width: 96,
                          height: 96,
                          showBigImageOnTap: true,
                        ),
                      ),
                  ],
                ),
              ],
              if (page.payments.isNotEmpty) ...[
                SectionTitle(title: 'Payments'.tr()),
                for (final payment in page.payments)
                  PaymentTile(
                    payment: payment,
                    onTap: () => open(Routes.paymentForm, {'payment': payment}),
                  ),
              ],
              if (page.returns.isNotEmpty) ...[
                SectionTitle(title: 'Returns'.tr()),
                for (final item in page.returns)
                  AppCard(
                    onTap: () => open(Routes.purchaseReturnDetails, item.id),
                    child: InfoLine(
                      label: FormatHelper.date(item.returnDate),
                      value: FormatHelper.money(item.total),
                      isBold: true,
                    ),
                  ),
              ],
              if ((invoice.notes ?? '').isNotEmpty) ...[
                SectionTitle(title: 'Notes'.tr()),
                Text(invoice.notes!, style: AppTextStyle.body),
              ],
              CreatedByLine(
                name: invoice.createdByName,
                date: invoice.createdAt,
              ),
              const SizedBox(height: 16),
              AppDeleteButton(
                title: 'Delete this order?'.tr(),
                message: 'Its payments are deleted with it.'.tr(),
                onDelete: () =>
                    getIt<PurchasesRepository>().deletePurchaseInvoice(id),
              ),
            ],
          );
        },
      ),
    );
  }
}
