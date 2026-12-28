import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';

// Date, what was bought, total, paid and remaining, with the totals at the end
class OrdersTable extends StatelessWidget {
  final List<PurchaseInvoiceModel> orders;
  final ValueChanged<PurchaseInvoiceModel> onTap;
  const OrdersTable({super.key, required this.orders, required this.onTap});

  static const List<int> _flex = [5, 4, 4, 4];

  double _sum(double? Function(PurchaseInvoiceModel) value) =>
      orders.fold(0, (sum, order) => sum + (value(order) ?? 0));

  Widget _row(List<String> cells, {bool isBold = false, Color? lastColor}) {
    return Row(
      children: [
        for (final (index, cell) in cells.indexed)
          Expanded(
            flex: _flex[index],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: index == 0
                    ? AlignmentDirectional.centerStart
                    : AlignmentDirectional.centerEnd,
                child: Text(
                  cell,
                  style: AppTextStyle.body.copyWith(
                    color: index == cells.length - 1 && lastColor != null
                        ? lastColor
                        : AppColors.textMain,
                    fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.backGround2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        children: [
          Container(
            color: AppColors.backGround3,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: _row([
              'Order'.tr(),
              'Total'.tr(),
              'Paid'.tr(),
              'Remaining'.tr(),
            ], isBold: true),
          ),
          for (final order in orders)
            InkWell(
              onTap: () => onTap(order),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 9,
                ),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AppColors.borderColor),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _row([
                      FormatHelper.date(order.invoiceDate),
                      FormatHelper.number(order.total),
                      FormatHelper.number(order.paidAmount),
                      FormatHelper.number(order.remaining),
                    ], lastColor: AppColors.burgundy),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Text(
                        order.isOpeningBalance == true
                            ? 'Opening balance'.tr()
                            : order.summary ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.smallBody,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: _row(
              [
                'Total'.tr(),
                FormatHelper.number(_sum((x) => x.total)),
                FormatHelper.number(_sum((x) => x.paidAmount)),
                FormatHelper.number(_sum((x) => x.remaining)),
              ],
              isBold: true,
              lastColor: AppColors.burgundy,
            ),
          ),
        ],
      ),
    );
  }
}
