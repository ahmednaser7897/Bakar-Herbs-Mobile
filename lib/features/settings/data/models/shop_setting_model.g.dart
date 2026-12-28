// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_setting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopSettingModel _$ShopSettingModelFromJson(Map<String, dynamic> json) =>
    ShopSettingModel(
      shopName: json['shopName'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] as String?,
      expiryAlertDays: (json['expiryAlertDays'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ShopSettingModelToJson(ShopSettingModel instance) =>
    <String, dynamic>{
      'shopName': ?instance.shopName,
      'phone': ?instance.phone,
      'address': ?instance.address,
      'expiryAlertDays': ?instance.expiryAlertDays,
    };
