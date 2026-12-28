import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_sized_box.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/data/storage/local/app_prefs.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_save_button.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/auth/data/repository/auth_repository.dart';
import 'package:bakar_herbs/features/auth/view/widgets/auth_header.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _phoneController.text = '01121362555';
    _passwordController.text = 'Owner@123';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppSizedBox.h4,
                AuthHeader(
                  title: 'Welcome'.tr(),
                  subtitle: 'Log in to manage your shop'.tr(),
                ),
                CustomTextField(
                  controller: _phoneController,
                  hint: 'Mobile number'.tr(),
                  type: TextInputType.phone,
                  prefix: const Icon(
                    Icons.phone_outlined,
                    color: AppColors.primary,
                  ),
                  validator: Validations.phoneValidation,
                ),
                AppSizedBox.h2,
                CustomTextField(
                  controller: _passwordController,
                  hint: 'Password'.tr(),
                  type: TextInputType.visiblePassword,
                  prefix: const Icon(
                    Icons.lock_outline_rounded,
                    color: AppColors.primary,
                  ),
                  validator: Validations.normalValidation,
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      Routes.forgetPasswordScreen,
                    ),
                    child: Text(
                      'Forgot your password?'.tr(),
                      style: AppTextStyle.body.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                AppSizedBox.h2,
                AppSaveButton(
                  text: 'Login'.tr(),
                  showMessage: false,
                  onSave: () {
                    if (!_formKey.currentState!.validate()) return null;
                    return getIt<AuthRepository>().login({
                      'phone': FormatHelper.englishDigits(
                        _phoneController.text.trim(),
                      ),
                      'password': _passwordController.text,
                    });
                  },
                  onSuccess: (response) async {
                    await getIt<AppPreferences>().login(response.data);
                    if (!context.mounted) return;
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      Routes.mainScreen,
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
