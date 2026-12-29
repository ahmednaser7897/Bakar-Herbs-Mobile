import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';

// The value is the server's date, "2026-12-27"
class AppDateField extends StatefulWidget {
  final String label;
  final String? value;
  final ValueChanged<String?> onChanged;
  final bool isRequired;
  final DateTime? firstDate;
  final DateTime? lastDate;
  // Asks for the year first, because a birth date is far from today
  final bool isBirthDate;
  const AppDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.isRequired = true,
    this.firstDate,
    this.lastDate,
    this.isBirthDate = false,
  });

  @override
  State<AppDateField> createState() => _AppDateFieldState();
}

class _AppDateFieldState extends State<AppDateField> {
  late final TextEditingController _controller = TextEditingController(
    text: _text,
  );

  String get _text =>
      widget.value == null ? '' : FormatHelper.date(widget.value);

  @override
  void didUpdateWidget(AppDateField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.text = _text;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: _controller,
      hint: widget.label,
      readOnly: true,
      validator: (value) => widget.isRequired && (value ?? '').isEmpty
          ? 'This field is required'.tr()
          : null,
      suffixIcon: !widget.isRequired && widget.value != null
          ? GestureDetector(
              onTap: () => widget.onChanged(null),
              child: const Icon(Icons.close_rounded, color: AppColors.grey),
            )
          : const Icon(
              Icons.calendar_today_rounded,
              size: 18,
              color: AppColors.primary,
            ),
      onTap: () async {
        FocusScope.of(context).unfocus();
        final first = widget.firstDate ?? DateTime(2020);
        final last = widget.lastDate ?? DateTime.now();
        var initial =
            DateTime.tryParse(widget.value ?? '') ??
            (widget.isBirthDate ? DateTime(2000) : DateTime.now());
        if (initial.isAfter(last)) initial = last;
        if (initial.isBefore(first)) initial = first;
        final date = await showDatePicker(
          context: context,
          initialDate: initial,
          firstDate: first,
          lastDate: last,
          initialDatePickerMode: widget.isBirthDate
              ? DatePickerMode.year
              : DatePickerMode.day,
        );
        if (date != null) widget.onChanged(FormatHelper.serverDate(date));
      },
    );
  }
}
