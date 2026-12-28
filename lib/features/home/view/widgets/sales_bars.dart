import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/reports/data/models/report_model.dart';

// One bar for each day, the number above it and the day under it
class SalesBars extends StatelessWidget {
  final List<PeriodRowModel> days;
  const SalesBars({super.key, required this.days});

  static const double _height = 96;

  @override
  Widget build(BuildContext context) {
    final highest = days.fold<double>(
      0,
      (max, day) => (day.sales ?? 0) > max ? day.sales! : max,
    );
    if (highest == 0) {
      return Padding(
        padding: const EdgeInsets.all(12),
        child: Center(
          child: Text(
            'No sales written in these days'.tr(),
            style: AppTextStyle.body,
          ),
        ),
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final day in days)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      FormatHelper.number(day.sales),
                      style: AppTextStyle.smallBody,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    height: 3 + _height * (day.sales ?? 0) / highest,
                    constraints: const BoxConstraints(maxWidth: 26),
                    decoration: BoxDecoration(
                      color: day == days.last
                          ? AppColors.secondary
                          : AppColors.primary,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(6),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${DateTime.tryParse(day.date ?? '')?.day ?? ''}',
                    style: AppTextStyle.smallBody,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
