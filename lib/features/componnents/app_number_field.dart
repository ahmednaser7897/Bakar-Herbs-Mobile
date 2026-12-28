import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';

// Money and quantities. "suffix" is the unit, such as EGP or kilo
class AppNumberField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? suffix;
  final bool isRequired;
  final ValueChanged<String>? onChange;
  const AppNumberField({
    super.key,
    required this.controller,
    required this.label,
    this.suffix,
    this.isRequired = false,
    this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      hint: label,
      type: const TextInputType.numberWithOptions(decimal: true),
      onChange: onChange,
      // Typing replaces the old number instead of joining it
      onTap: () => controller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: controller.text.length,
      ),
      suffixIcon: suffix == null
          ? null
          : Padding(
              // The Arabic font sits high, this puts it on the line of the text
              padding: const EdgeInsets.only(top: 6),
              child: Text(suffix!, maxLines: 1, style: AppTextStyle.smallBody),
            ),
      validator: isRequired
          ? Validations.priceValidation
          : Validations.optionalNumberValidation,
    );
  }
}
