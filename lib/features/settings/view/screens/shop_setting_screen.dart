import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/app_load_view.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/settings/data/models/shop_setting_model.dart';
import 'package:bakar_herbs/features/settings/data/repository/settings_repository.dart';

class ShopSettingScreen extends StatefulWidget {
  const ShopSettingScreen({super.key});

  @override
  State<ShopSettingScreen> createState() => _ShopSettingScreenState();
}

class _ShopSettingScreenState extends State<ShopSettingScreen> {
  ShopSettingModel? _setting;

  @override
  Widget build(BuildContext context) {
    if (_setting != null) return _SettingForm(setting: _setting!);
    return Scaffold(
      appBar: CustomAppBar(title: 'Shop details'.tr()),
      body: AppLoadView<ShopSettingModel>(
        request: getIt<SettingsRepository>().getShopSetting,
        builder: (context, setting, reload) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) setState(() => _setting = setting);
          });
          return const SizedBox();
        },
      ),
    );
  }
}

class _SettingForm extends StatefulWidget {
  final ShopSettingModel setting;
  const _SettingForm({required this.setting});

  @override
  State<_SettingForm> createState() => _SettingFormState();
}

class _SettingFormState extends State<_SettingForm> {
  late final _nameController = TextEditingController(
    text: widget.setting.shopName,
  );
  late final _phoneController = TextEditingController(
    text: widget.setting.phone,
  );
  late final _addressController = TextEditingController(
    text: widget.setting.address,
  );
  late final _daysController = TextEditingController(
    text: '${widget.setting.expiryAlertDays ?? 30}',
  );

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _daysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppFormScreen(
      title: 'Shop details'.tr(),
      onSave: () => getIt<SettingsRepository>().updateShopSetting(
        ShopSettingModel(
          shopName: _nameController.text.trim(),
          phone: _phoneController.text.trim(),
          address: _addressController.text.trim(),
          expiryAlertDays: FormatHelper.parse(_daysController.text)?.round(),
        ),
      ),
      children: [
        CustomTextField(
          controller: _nameController,
          hint: 'Name of the shop'.tr(),
          validator: Validations.normalValidation,
        ),
        CustomTextField(
          controller: _phoneController,
          hint: 'Phone on the invoice (optional)'.tr(),
          type: TextInputType.phone,
        ),
        CustomTextField(
          controller: _addressController,
          hint: 'Address on the invoice (optional)'.tr(),
        ),
        AppNumberField(
          controller: _daysController,
          label: 'Warn before the expiry date by'.tr(),
          suffix: 'day'.tr(),
          isRequired: true,
        ),
      ],
    );
  }
}
