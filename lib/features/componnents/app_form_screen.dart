import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/componnents/app_save_button.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';

// Fields that scroll above a save button that stays in its place
class AppFormScreen extends StatefulWidget {
  final String title;
  final List<Widget> children;
  final ApiResult<dynamic>? Function() onSave;
  final void Function(BaseResponse<dynamic> response)? onSuccess;
  final String? saveText;
  final Widget? footer;
  final List<Widget>? actions;
  const AppFormScreen({
    super.key,
    required this.title,
    required this.children,
    required this.onSave,
    this.onSuccess,
    this.saveText,
    this.footer,
    this.actions,
  });

  @override
  State<AppFormScreen> createState() => _AppFormScreenState();
}

class _AppFormScreenState extends State<AppFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.title, actions: widget.actions),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final child in widget.children) ...[
                      child,
                      const SizedBox(height: 14),
                    ],
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
              decoration: const BoxDecoration(
                color: AppColors.backGround2,
                border: Border(top: BorderSide(color: AppColors.borderColor)),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.footer != null) widget.footer!,
                    AppSaveButton(
                      text: widget.saveText ?? 'Save'.tr(),
                      onSave: () => _formKey.currentState!.validate()
                          ? widget.onSave()
                          : null,
                      onSuccess: (response) => widget.onSuccess != null
                          ? widget.onSuccess!(response)
                          : Navigator.pop(context, true),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
