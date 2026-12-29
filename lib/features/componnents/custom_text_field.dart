import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/constants.dart';
import 'package:bakar_herbs/core/extensions.dart';
import 'dart:ui' as ui;

import '../../../../core/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final int? max;
  final int? min;
  final double? width;
  final String? Function(String?)? validator;
  final String? hint;
  final bool? enable;
  final bool align;
  final TextEditingController controller;
  final Widget? prefix;
  final Widget? suffixIcon;
  final TextInputType? type;
  final VoidCallback? onTapPassword;
  final void Function(String)? onChange;
  final void Function(String)? onSaved;
  final void Function(String)? onFieldSubmitted;
  final double radius;
  final double? verticalContentPadding;
  final double? horizontalContentPadding;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final bool readOnly;
  final TextInputAction? action;
  final bool isPhone;
  final String? initialValue;
  final int? maxLength;
  const CustomTextField({
    required this.controller,
    this.onSaved,
    this.onFieldSubmitted,
    this.readOnly = false,
    this.action,
    this.enable = true,
    this.align = true,
    required this.hint,
    this.verticalContentPadding,
    this.horizontalContentPadding,
    this.max = 1,
    this.min,
    this.onChange,
    this.type,
    this.validator,
    this.onTapPassword,
    super.key,
    this.prefix,
    this.onTap,
    this.radius = Constants.defaultRadius,
    this.width,
    this.suffixIcon,
    this.focusNode,
    this.isPhone = false,
    this.maxLength,
    this.initialValue,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  final ValueNotifier<TextDirection> _textDir = ValueNotifier(
    ui.TextDirection.ltr,
  );
  late bool showPassword;
  @override
  void initState() {
    super.initState();

    showPassword = true;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(widget.radius.sp),
      ),
      width: widget.width,
      //height: 6.5.h,
      child: ValueListenableBuilder<TextDirection>(
        valueListenable: _textDir,
        builder: (context, value, child) {
          if (widget.controller.text.trim().length < 100) {
            final dir = getDirection(widget.controller.text);
            if (dir != value) _textDir.value = dir;
          }
          return TextFormField(
            initialValue: widget.initialValue,
            onTap: () {
              widget.onTap != null ? widget.onTap!() : null;
              if (widget.controller.selection ==
                  TextSelection.fromPosition(
                    TextPosition(offset: widget.controller.text.length - 1),
                  )) {
                setState(() {
                  widget.controller.selection = TextSelection.fromPosition(
                    TextPosition(offset: widget.controller.text.length),
                  );
                });
              }
            },
            maxLength: widget.maxLength,
            readOnly: widget.readOnly,
            textDirection: widget.align ? _textDir.value : TextDirection.rtl,
            onSaved: (widget.onSaved != null)
                ? (newValue) {
                    if (newValue!.trim().length < 100) {
                      final dir = getDirection(newValue);
                      if (dir != value) _textDir.value = dir;
                    }
                    return widget.onSaved!(newValue);
                  }
                : null,
            onChanged: (input) {
              if (input.trim().length < 100) {
                final dir = getDirection(input);
                if (dir != value) _textDir.value = dir;
              }
              if (widget.onChange != null) {
                widget.onChange!(input);
              }
            },
            //autovalidateMode: AutovalidateMode.onUserInteraction,
            enabled: widget.enable,
            focusNode: widget.focusNode,
            onFieldSubmitted: (value) {
              if (widget.onFieldSubmitted != null) {
                widget.onFieldSubmitted!(value);
                FocusScope.of(context).requestFocus(FocusNode());
              }
            },
            textInputAction: widget.action,
            maxLines: widget.max,
            minLines: widget.min,
            obscuringCharacter: '*',
            controller: widget.controller,

            // cursorColor: AppColors.primary,
            // style: AppTextStyle.getBoldStyle(
            //   color: AppColors.blackColor,
            //   fontSize: 12.sp,
            // ),
            keyboardType: widget.type,
            textAlignVertical: TextAlignVertical.center,
            obscureText: widget.type == TextInputType.visiblePassword
                ? showPassword
                : false,
            validator: widget.validator,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.backGround2,
              contentPadding: EdgeInsets.symmetric(
                vertical: widget.verticalContentPadding ?? 1.2.h,
                horizontal: widget.horizontalContentPadding ?? 3.w,
              ),
              alignLabelWithHint: true,
              suffixIconConstraints: const BoxConstraints(
                minWidth: 25,
                minHeight: 25,
                maxHeight: 55,
                maxWidth: 90,
              ),
              prefixIconConstraints: (!widget.isPhone)
                  ? const BoxConstraints(
                      // minWidth: 25,
                      // minHeight: 25,
                      maxHeight: 55,
                      maxWidth: 100,
                    )
                  : null,
              suffixIcon: widget.type == TextInputType.visiblePassword
                  ? Material(
                      color: Colors.transparent,
                      shape: const CircleBorder(),
                      clipBehavior: Clip.hardEdge,
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            showPassword = !showPassword;
                          });
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 3.w,
                            vertical: 2.w,
                          ),
                          child: Icon(
                            showPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: AppColors.textSub,
                          ),
                        ),
                      ),
                    )
                  : widget.suffixIcon != null
                  ? Padding(
                      padding: EdgeInsetsDirectional.only(start: 3.w, end: 5.w),
                      child: widget.suffixIcon,
                    )
                  : null,
              prefixIcon: widget.prefix != null
                  ? GestureDetector(
                      onTap: widget.onTapPassword,
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(
                          start: 5.w,
                          end: 3.w,
                        ),
                        child: widget.prefix,
                      ),
                    )
                  : null,
              hintText: widget.hint!,
              labelText: widget.hint!,
              labelStyle: TextStyle(
                fontSize: 14,
                color: AppColors.textSub.withValues(alpha: 0.8),
              ),
              hintStyle: TextStyle(
                fontSize: 14,
                color: AppColors.textSub.withValues(alpha: 0.8),
              ),
              enabledBorder: enabledBorder(radius: widget.radius.sp),
              border: border(radius: widget.radius.sp),
              disabledBorder: disabledBorder(radius: widget.radius.sp),
              focusedBorder: focusedBorder(radius: widget.radius.sp),
              focusedErrorBorder: errorBorder(radius: widget.radius.sp),
              errorBorder: errorBorder(radius: widget.radius.sp),
            ),
          );
        },
      ),
    );
  }

  // Arabic letters go right to left and Latin ones left to right.
  // Empty fields and numbers follow the language of the app.
  TextDirection getDirection(String v) {
    if (RegExp('[\\u0600-\\u06FF]').hasMatch(v)) return TextDirection.rtl;
    if (RegExp('[a-zA-Z]').hasMatch(v)) return TextDirection.ltr;
    return Directionality.of(context);
  }
}

OutlineInputBorder errorBorder({double? radius}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius ?? 10),
    borderSide: const BorderSide(color: AppColors.error, width: 1.5),
  );
}

OutlineInputBorder disabledBorder({double? radius}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius ?? 10),
    borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
  );
}

OutlineInputBorder focusedBorder({double? radius}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius ?? 10),
    borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
  );
}

OutlineInputBorder border({double? radius}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius ?? 10),
    borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
  );
}

OutlineInputBorder enabledBorder({double? radius}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius ?? 10),
    borderSide: const BorderSide(color: AppColors.borderColor, width: 1),
  );
}
