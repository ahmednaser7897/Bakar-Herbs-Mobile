import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/core/helpers/location_helper.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/features/addresses/data/models/address_model.dart';
import 'package:bakar_herbs/features/addresses/data/repository/addresses_repository.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_delete_button.dart';
import 'package:bakar_herbs/features/componnents/app_form_screen.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/loading_widget.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';

class AddressFormScreen extends StatefulWidget {
  final AddressModel? address;
  const AddressFormScreen({super.key, this.address});

  @override
  State<AddressFormScreen> createState() => _AddressFormScreenState();
}

class _AddressFormScreenState extends State<AddressFormScreen> {
  late final _address = widget.address;
  late final _label = TextEditingController(text: _address?.label);
  late final _country = TextEditingController(
    text: _address?.country ?? 'Egypt'.tr(),
  );
  late final _city = TextEditingController(text: _address?.city);
  late final _area = TextEditingController(text: _address?.area);
  late final _description = TextEditingController(text: _address?.description);
  late final _phone = TextEditingController(text: _address?.phone);
  late double? _latitude = _address?.latitude;
  late double? _longitude = _address?.longitude;
  late bool _isDefault = _address?.isDefault ?? false;
  bool _isLocating = false;
  String? _placeName;
  bool _isNaming = false;
  // What the location wrote in the city and area, to know it from typed text
  String _filledCity = '';
  String _filledArea = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A saved address keeps only the numbers, so its name is read again
    if (_placeName == null && !_isNaming) _readPlaceName();
  }

  @override
  void dispose() {
    for (final x in [_label, _country, _city, _area, _description, _phone]) {
      x.dispose();
    }
    super.dispose();
  }

  Future<void> _locate() async {
    setState(() => _isLocating = true);
    final result = await LocationHelper.current();
    if (!mounted) return;
    setState(() => _isLocating = false);
    result.fold(
      (reason) => CustomToast.show(message: reason, type: ToastType.error),
      (position) => _setPlace(position.latitude, position.longitude),
    );
  }

  Future<void> _chooseFromMap() async {
    // So the keyboard doesn't open again after the map
    FocusScope.of(context).unfocus();
    final hasLocation = _latitude != null && _longitude != null;
    final place = await Navigator.pushNamed(
      context,
      Routes.mapPicker,
      arguments: {
        'initial': hasLocation ? LatLng(_latitude!, _longitude!) : null,
      },
    );
    if (mounted && place is LatLng) _setPlace(place.latitude, place.longitude);
  }

  void _setPlace(double latitude, double longitude) {
    _latitude = latitude;
    _longitude = longitude;
    _readPlaceName(fillFields: true);
  }

  // Writes only in an empty field, or over what an earlier place wrote
  String _fill(TextEditingController field, String filled, String? value) {
    final text = field.text.trim();
    if (text.isNotEmpty && text != filled) return filled;
    return field.text = value ?? '';
  }

  Future<void> _readPlaceName({bool fillFields = false}) async {
    final latitude = _latitude;
    final longitude = _longitude;
    if (latitude == null || longitude == null) return;
    setState(() {
      _placeName = null;
      _isNaming = true;
    });
    final place = await LocationHelper.placeAt(
      latitude,
      longitude,
      context.locale,
    );
    // The place was removed or changed while its name was loading
    if (!mounted || latitude != _latitude || longitude != _longitude) return;
    setState(() {
      _placeName = place?.name;
      _isNaming = false;
    });
    if (!fillFields || place == null) return;
    _filledCity = _fill(_city, _filledCity, place.city);
    _filledArea = _fill(_area, _filledArea, place.area);
  }

  String _locationText() {
    if (_latitude == null || _longitude == null) {
      return 'Optional, it fills the city and area for you'.tr();
    }
    if (_isNaming) return 'Reading the place name...'.tr();
    return _placeName ??
        "The place is set, but its name isn't available now".tr();
  }

  AddressRequest _request() {
    String? text(TextEditingController controller) =>
        controller.text.trim().isEmpty ? null : controller.text.trim();
    return AddressRequest(
      label: text(_label),
      country: text(_country),
      city: text(_city),
      area: text(_area),
      description: text(_description),
      latitude: _latitude,
      longitude: _longitude,
      phone: text(_phone) == null
          ? null
          : FormatHelper.englishDigits(_phone.text.trim()),
      isDefault: _isDefault,
    );
  }

  @override
  Widget build(BuildContext context) {
    final id = _address?.id;
    final repository = getIt<AddressesRepository>();
    // The main address changes by choosing another one, not by turning it off
    final isMain = _address?.isDefault == true;
    return AppFormScreen(
      title: (id == null ? 'New address' : 'Edit address').tr(),
      onSave: () => id == null
          ? repository.addAddress(_request())
          : repository.updateAddress(id, _request()),
      children: [
        CustomTextField(
          controller: _label,
          hint: 'Address name, such as home (optional)'.tr(),
          maxLength: 100,
        ),
        CustomTextField(
          controller: _country,
          hint: 'Country'.tr(),
          validator: Validations.normalValidation,
        ),
        CustomTextField(
          controller: _city,
          hint: 'City'.tr(),
          validator: Validations.normalValidation,
        ),
        CustomTextField(controller: _area, hint: 'Area (optional)'.tr()),
        CustomTextField(
          controller: _description,
          hint: 'Street, building, floor and landmark (optional)'.tr(),
          max: 4,
          min: 2,
          maxLength: 500,
        ),
        CustomTextField(
          controller: _phone,
          hint: 'Mobile number for this address (optional)'.tr(),
          type: TextInputType.phone,
          validator: (value) => (value ?? '').trim().isEmpty
              ? null
              : Validations.phoneValidation(value),
        ),
        _location(),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _isDefault,
          title: Text('Main address'.tr(), style: AppTextStyle.subTitle),
          onChanged: isMain
              ? null
              : (value) => setState(() => _isDefault = value),
        ),
        if (id != null)
          AppDeleteButton(
            title: 'Delete this address?'.tr(),
            onDelete: () => repository.deleteAddress(id),
          ),
      ],
    );
  }

  Widget _location() {
    final hasLocation = _latitude != null && _longitude != null;
    return AppCard(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.location_on_rounded, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Place on the map'.tr(), style: AppTextStyle.subTitle),
                    Text(_locationText(), style: AppTextStyle.subBody),
                  ],
                ),
              ),
              if (hasLocation && !_isLocating)
                IconButton(
                  icon: const Icon(Icons.close_rounded, color: AppColors.grey),
                  onPressed: () => setState(() {
                    _latitude = null;
                    _longitude = null;
                    _placeName = null;
                    _isNaming = false;
                  }),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _locationButton(
                  icon: Icons.my_location_rounded,
                  text: 'My current place'.tr(),
                  isLoading: _isLocating,
                  onTap: _locate,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _locationButton(
                  icon: Icons.map_rounded,
                  text: 'Choose from the map'.tr(),
                  onTap: _chooseFromMap,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _locationButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    bool isLoading = false,
  }) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.borderColor),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      ),
      onPressed: _isLocating ? null : onTap,
      icon: isLoading ? const LoaderWidget(size: 18) : Icon(icon, size: 18),
      label: FittedBox(fit: BoxFit.scaleDown, child: Text(text)),
    );
  }
}
