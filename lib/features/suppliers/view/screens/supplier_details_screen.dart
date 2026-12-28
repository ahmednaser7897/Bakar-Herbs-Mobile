import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/core/helpers/luanch_url.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_return_model.dart';
import 'package:bakar_herbs/features/purchases/data/repository/purchases_repository.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_model.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_payment_model.dart';
import 'package:bakar_herbs/features/suppliers/data/repository/suppliers_repository.dart';
import 'package:bakar_herbs/features/suppliers/view/widgets/orders_table.dart';
import 'package:bakar_herbs/features/suppliers/view/widgets/payment_tile.dart';

typedef _SupplierPage = ({
  SupplierModel supplier,
  List<PurchaseInvoiceModel> orders,
  List<SupplierPaymentModel> payments,
  List<PurchaseReturnModel> returns,
});

class SupplierDetailsScreen extends StatelessWidget {
  final int id;
  const SupplierDetailsScreen({super.key, required this.id});

  ApiResult<_SupplierPage> _load() => loadTogether(
    [
      getIt<SuppliersRepository>().getSupplier(id),
      getIt<PurchasesRepository>().getPurchaseInvoices({'supplierId': id}),
      getIt<SuppliersRepository>().getPayments({'supplierId': id}),
      getIt<PurchasesRepository>().getPurchaseReturns({'supplierId': id}),
    ],
    (data) => (
      supplier: data[0] as SupplierModel,
      orders: data[1] as List<PurchaseInvoiceModel>? ?? [],
      payments: data[2] as List<SupplierPaymentModel>? ?? [],
      returns: data[3] as List<PurchaseReturnModel>? ?? [],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Supplier account'.tr()),
      body: AppLoadView<_SupplierPage>(
        request: _load,
        builder: (context, page, reload) {
          final supplier = page.supplier;
          Future<void> open(String route, [Object? arguments]) async {
            await Navigator.pushNamed(context, route, arguments: arguments);
            reload();
          }

          final supplierArguments = {
            'supplierId': id,
            'supplierName': supplier.name,
          };
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          supplier.name ?? '',
                          style: AppTextStyle.subHeadline,
                        ),
                        if (supplier.phone != null)
                          Text(supplier.phone!, style: AppTextStyle.body),
                      ],
                    ),
                  ),
                  if (supplier.phone != null)
                    AppBarButton(
                      icon: Icons.phone_rounded,
                      color: AppColors.green,
                      onTap: () =>
                          LaunchHelper.callPhoneNumber(supplier.phone!),
                    ),
                  AppBarButton(
                    icon: Icons.edit_rounded,
                    onTap: () => open(Routes.supplierForm, supplier),
                  ),
                ],
              ),
              if ((supplier.notes ?? '').isNotEmpty)
                Text(supplier.notes!, style: AppTextStyle.body),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  children: [
                    InfoLine(
                      label: 'Total of the orders'.tr(),
                      value: FormatHelper.money(supplier.invoicesTotal),
                    ),
                    InfoLine(
                      label: 'Paid'.tr(),
                      value: FormatHelper.money(supplier.paidTotal),
                    ),
                    if ((supplier.returnsTotal ?? 0) > 0)
                      InfoLine(
                        label: 'Returns'.tr(),
                        value: FormatHelper.money(supplier.returnsTotal),
                      ),
                    if ((supplier.refundsTotal ?? 0) > 0)
                      InfoLine(
                        label: 'Money that came back'.tr(),
                        value: FormatHelper.money(supplier.refundsTotal),
                      ),
                    const Divider(color: AppColors.borderColor),
                    InfoLine(
                      label: (supplier.remaining ?? 0) < 0
                          ? 'Credit for you'.tr()
                          : 'Remaining for the supplier'.tr(),
                      value: FormatHelper.money(
                        (supplier.remaining ?? 0).abs(),
                      ),
                      color: AppColors.burgundy,
                      isBold: true,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'Pay'.tr(),
                      onTap: () => open(Routes.paymentForm, supplierArguments),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomButton(
                      text: 'New order'.tr(),
                      butcolor: AppColors.secondary,
                      onTap: () =>
                          open(Routes.purchaseInvoiceForm, supplierArguments),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              SectionTitle(title: 'Orders'.tr()),
              if (page.orders.isEmpty)
                Text('No purchase orders yet'.tr(), style: AppTextStyle.body)
              else
                OrdersTable(
                  orders: page.orders,
                  onTap: (order) =>
                      open(Routes.purchaseInvoiceDetails, order.id),
                ),
              if (page.payments.isNotEmpty) ...[
                SectionTitle(title: 'Payments'.tr()),
                for (final payment in page.payments)
                  PaymentTile(
                    payment: payment,
                    onTap: () => open(Routes.paymentForm, {'payment': payment}),
                  ),
              ],
              SectionTitle(
                title: 'Returns'.tr(),
                action: 'Add a return'.tr(),
                onAction: () =>
                    open(Routes.purchaseReturnForm, supplierArguments),
              ),
              for (final item in page.returns)
                AppCard(
                  onTap: () => open(Routes.purchaseReturnDetails, item.id),
                  child: InfoLine(
                    label: FormatHelper.date(item.returnDate),
                    value: FormatHelper.money(item.total),
                    isBold: true,
                  ),
                ),
              const SizedBox(height: 16),
              AppDeleteButton(
                title: '${'Delete'.tr()} ${supplier.name}؟',
                onDelete: () => getIt<SuppliersRepository>().deleteSupplier(id),
              ),
            ],
          );
        },
      ),
    );
  }
}
