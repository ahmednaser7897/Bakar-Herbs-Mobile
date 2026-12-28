// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unit_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnitModel _$UnitModelFromJson(Map<String, dynamic> json) => UnitModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  nameAr: json['nameAr'] as String?,
  nameEn: json['nameEn'] as String?,
  type: $enumDecodeNullable(_$UnitTypeEnumMap, json['type']),
);

Map<String, dynamic> _$UnitModelToJson(UnitModel instance) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
  'nameAr': ?instance.nameAr,
  'nameEn': ?instance.nameEn,
  'type': ?_$UnitTypeEnumMap[instance.type],
};

const _$UnitTypeEnumMap = {
  UnitType.weight: 'Weight',
  UnitType.piece: 'Piece',
  UnitType.pack: 'Pack',
};

UnitRequest _$UnitRequestFromJson(Map<String, dynamic> json) => UnitRequest(
  nameAr: json['nameAr'] as String?,
  nameEn: json['nameEn'] as String?,
  type: $enumDecodeNullable(_$UnitTypeEnumMap, json['type']),
);

Map<String, dynamic> _$UnitRequestToJson(UnitRequest instance) =>
    <String, dynamic>{
      'nameAr': ?instance.nameAr,
      'nameEn': ?instance.nameEn,
      'type': ?_$UnitTypeEnumMap[instance.type],
    };
