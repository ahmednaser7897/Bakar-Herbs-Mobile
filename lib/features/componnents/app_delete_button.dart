import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/cubits/save_cubit.dart';
import 'package:bakar_herbs/features/componnents/confirm_sheet.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';

// Asks first, deletes, then closes the screen
class AppDeleteButton extends StatelessWidget {
  final String title;
  final String? message;
  final ApiResult<dynamic> Function() onDelete;
  const AppDeleteButton({
    super.key,
    required this.title,
    this.message,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SaveCubit(),
      child: BlocConsumer<SaveCubit, SaveState>(
        listener: (context, state) {
          if (state is SaveSuccess) {
            CustomToast.show(message: state.response.message ?? '');
            Navigator.pop(context, true);
          } else if (state is SaveError) {
            CustomToast.show(message: state.error, type: ToastType.error);
          }
        },
        builder: (context, state) => CustomButton(
          text: 'Delete'.tr(),
          isLoading: state is SaveLoading,
          butcolor: AppColors.error.withValues(alpha: .1),
          txtcolor: AppColors.error,
          onTap: () async {
            final confirmed = await showConfirmSheet(
              context: context,
              title: title,
              message: message,
              confirmText: 'Delete'.tr(),
            );
            if (confirmed && context.mounted) {
              context.read<SaveCubit>().save(onDelete());
            }
          },
        ),
      ),
    );
  }
}
