// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressModel _$AddressModelFromJson(Map<String, dynamic> json) => AddressModel(
  id: (json['id'] as num?)?.toInt(),
  label: json['label'] as String?,
  country: json['country'] as String?,
  city: json['city'] as String?,
  area: json['area'] as String?,
  description: json['description'] as String?,
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  phone: json['phone'] as String?,
  isDefault: json['isDefault'] as bool?,
);

Map<String, dynamic> _$AddressModelToJson(AddressModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'label': ?instance.label,
      'country': ?instance.country,
      'city': ?instance.city,
      'area': ?instance.area,
      'description': ?instance.description,
      'latitude': ?instance.latitude,
      'longitude': ?instance.longitude,
      'phone': ?instance.phone,
      'isDefault': ?instance.isDefault,
    };

AddressRequest _$AddressRequestFromJson(Map<String, dynamic> json) =>
    AddressRequest(
      label: json['label'] as String?,
      country: json['country'] as String?,
      city: json['city'] as String?,
      area: json['area'] as String?,
      description: json['description'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      phone: json['phone'] as String?,
      isDefault: json['isDefault'] as bool?,
    );

Map<String, dynamic> _$AddressRequestToJson(AddressRequest instance) =>
    <String, dynamic>{
      'label': ?instance.label,
      'country': ?instance.country,
      'city': ?instance.city,
      'area': ?instance.area,
      'description': ?instance.description,
      'latitude': ?instance.latitude,
      'longitude': ?instance.longitude,
      'phone': ?instance.phone,
      'isDefault': ?instance.isDefault,
    };
