// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BrandModel _$BrandModelFromJson(Map<String, dynamic> json) => BrandModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  nameAr: json['nameAr'] as String?,
  nameEn: json['nameEn'] as String?,
  description: json['description'] as String?,
  imageUrl: json['imageUrl'] as String?,
);

Map<String, dynamic> _$BrandModelToJson(BrandModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'nameAr': ?instance.nameAr,
      'nameEn': ?instance.nameEn,
      'description': ?instance.description,
      'imageUrl': ?instance.imageUrl,
    };

BrandRequest _$BrandRequestFromJson(Map<String, dynamic> json) => BrandRequest(
  nameAr: json['nameAr'] as String?,
  nameEn: json['nameEn'] as String?,
  description: json['description'] as String?,
  imageUrl: json['imageUrl'] as String?,
);

Map<String, dynamic> _$BrandRequestToJson(BrandRequest instance) =>
    <String, dynamic>{
      'nameAr': ?instance.nameAr,
      'nameEn': ?instance.nameEn,
      'description': ?instance.description,
      'imageUrl': ?instance.imageUrl,
    };
