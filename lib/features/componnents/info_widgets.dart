import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_sized_box.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';

// A title above a part of a screen, with an optional button on the other side
class SectionTitle extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;
  const SectionTitle({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTextStyle.title.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          if (action != null)
            InkWell(
              onTap: onAction,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Text(
                  action!,
                  style: AppTextStyle.body.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// "Total ........ 500"
class InfoLine extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;
  final bool isBold;
  const InfoLine({
    super.key,
    required this.label,
    required this.value,
    this.color,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyle.body),
          AppSizedBox.w4,
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTextStyle.body.copyWith(
                color: color ?? AppColors.textMain,
                fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final String text;
  final Color color;
  final IconData? icon;
  const StatusChip({
    super.key,
    required this.text,
    this.color = AppColors.primary,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.smallBody.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// A number with its name, two or three in a row
class StatTile extends StatelessWidget {
  final String label;
  final num? value;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.color = AppColors.primary,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.backGround2,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        side: BorderSide(color: AppColors.borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: color),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.subBody,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  FormatHelper.money(value),
                  style: AppTextStyle.title.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Who wrote the record and when
class CreatedByLine extends StatelessWidget {
  final String? name;
  final String? date;
  const CreatedByLine({super.key, this.name, this.date});

  @override
  Widget build(BuildContext context) {
    if (name == null) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        // The marks keep an English name from turning the line around
        '${'Entered by'.tr()} \u2068$name\u2069 • \u2068${FormatHelper.dateTime(date)}\u2069',
        style: AppTextStyle.smallBody.copyWith(color: AppColors.grey),
      ),
    );
  }
}

// A note inside a screen: a warning, or something to know
class NoteBox extends StatelessWidget {
  final String text;
  final Color color;
  final IconData icon;
  const NoteBox({
    super.key,
    required this.text,
    this.color = AppColors.orange,
    this.icon = Icons.info_outline_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: AppTextStyle.body.copyWith(color: color)),
          ),
        ],
      ),
    );
  }
}

// A row of choices that scrolls sideways
class ChoiceChips<T> extends StatelessWidget {
  final List<T> items;
  final T? value;
  final String Function(T) title;
  final ValueChanged<T> onChanged;
  final EdgeInsetsGeometry padding;
  const ChoiceChips({
    super.key,
    required this.items,
    required this.value,
    required this.title,
    required this.onChanged,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: padding,
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final isSelected = item == value;
          return GestureDetector(
            onTap: () => onChanged(item),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.backGround2,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.borderColor,
                ),
              ),
              child: Text(
                title(item),
                style: AppTextStyle.body.copyWith(
                  color: isSelected ? AppColors.white : AppColors.textMain,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// What is still owed, or a green word when nothing is
class RemainingAmount extends StatelessWidget {
  final double? value;
  const RemainingAmount({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    final remaining = value ?? 0;
    if (remaining == 0) {
      return StatusChip(
        text: 'Fully paid'.tr(),
        color: AppColors.green,
        icon: Icons.check_rounded,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          FormatHelper.money(remaining.abs()),
          style: AppTextStyle.subTitle.copyWith(
            color: remaining > 0 ? AppColors.burgundy : AppColors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          remaining > 0 ? 'Remaining'.tr() : 'Credit for you'.tr(),
          style: AppTextStyle.smallBody,
        ),
      ],
    );
  }
}

// "+ New ..." at the top of a list inside a tab
class AddRow extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const AddRow({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: TextButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.add_circle_rounded, color: AppColors.primary),
          label: Text(
            text,
            style: AppTextStyle.subTitle.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
