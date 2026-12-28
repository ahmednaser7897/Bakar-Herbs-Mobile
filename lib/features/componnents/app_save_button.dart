import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/cubits/save_cubit.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/componnents/custom_button.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';

// The button of every form. onSave checks the fields and gives back the request,
// or null when something is missing. While it runs the button can't be tapped again.
class AppSaveButton extends StatelessWidget {
  final String text;
  final ApiResult<dynamic>? Function() onSave;
  final void Function(BaseResponse<dynamic> response) onSuccess;
  final Color? color;
  final Color txtcolor;
  final bool showMessage;
  const AppSaveButton({
    super.key,
    required this.text,
    required this.onSave,
    required this.onSuccess,
    this.color,
    this.txtcolor = AppColors.white,
    this.showMessage = true,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SaveCubit(),
      child: BlocConsumer<SaveCubit, SaveState>(
        listener: (context, state) {
          if (state is SaveSuccess) {
            if (showMessage) {
              CustomToast.show(message: state.response.message ?? '');
            }
            onSuccess(state.response);
          } else if (state is SaveError) {
            CustomToast.show(message: state.error, type: ToastType.error);
          }
        },
        builder: (context, state) => CustomButton(
          text: text,
          butcolor: color,
          txtcolor: txtcolor,
          isLoading: state is SaveLoading,
          onTap: () {
            FocusScope.of(context).unfocus();
            final request = onSave();
            if (request != null) context.read<SaveCubit>().save(request);
          },
        ),
      ),
    );
  }
}
