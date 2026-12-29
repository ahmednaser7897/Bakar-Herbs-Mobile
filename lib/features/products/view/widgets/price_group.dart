import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';

// One price: what it is for, how much, and what is earned from it
typedef PriceItem = ({String title, double price, double? profit});

// The prices of one kind (retail, wholesale or cost), two beside each other
class PriceGroup extends StatelessWidget {
  final String title;
  final String? note;
  final IconData icon;
  final Color color;
  final List<PriceItem> items;
  const PriceGroup({
    super.key,
    required this.title,
    this.note,
    required this.icon,
    required this.color,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(width: 8),
              Text(
                title,
                style: AppTextStyle.subTitle.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  note ?? '',
                  textAlign: TextAlign.end,
                  style: AppTextStyle.subBody,
                ),
              ),
            ],
          ),
          for (var i = 0; i < items.length; i += 2)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: _tile(items[i])),
                    if (i + 1 < items.length) ...[
                      const SizedBox(width: 10),
                      Expanded(child: _tile(items[i + 1])),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _tile(PriceItem item) {
    final profit = item.profit;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: AppTextStyle.body,
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              FormatHelper.money(item.price),
              style: AppTextStyle.smallHeadline.copyWith(
                color: AppColors.textMain,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (profit != null) ...[
            const SizedBox(height: 6),
            StatusChip(
              text:
                  '${(profit < 0 ? 'Loss' : 'Profit').tr()} ${FormatHelper.money(profit.abs())}',
              color: profit < 0 ? AppColors.error : AppColors.green,
            ),
          ],
        ],
      ),
    );
  }
}
