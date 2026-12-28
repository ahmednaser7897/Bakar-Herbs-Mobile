import 'package:json_annotation/json_annotation.dart';

part 'shop_setting_model.g.dart';

@JsonSerializable()
class ShopSettingModel {
  String? shopName;
  String? phone;
  String? address;
  int? expiryAlertDays;

  ShopSettingModel({
    this.shopName,
    this.phone,
    this.address,
    this.expiryAlertDays,
  });

  factory ShopSettingModel.fromJson(Map<String, dynamic> json) =>
      _$ShopSettingModelFromJson(json);
  Map<String, dynamic> toJson() => _$ShopSettingModelToJson(this);
}
