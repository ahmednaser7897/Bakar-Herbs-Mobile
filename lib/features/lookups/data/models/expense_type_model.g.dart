// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_type_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseTypeModel _$ExpenseTypeModelFromJson(Map<String, dynamic> json) =>
    ExpenseTypeModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      nameAr: json['nameAr'] as String?,
      nameEn: json['nameEn'] as String?,
    );

Map<String, dynamic> _$ExpenseTypeModelToJson(ExpenseTypeModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'nameAr': ?instance.nameAr,
      'nameEn': ?instance.nameEn,
    };

ExpenseTypeRequest _$ExpenseTypeRequestFromJson(Map<String, dynamic> json) =>
    ExpenseTypeRequest(
      nameAr: json['nameAr'] as String?,
      nameEn: json['nameEn'] as String?,
    );

Map<String, dynamic> _$ExpenseTypeRequestToJson(ExpenseTypeRequest instance) =>
    <String, dynamic>{'nameAr': ?instance.nameAr, 'nameEn': ?instance.nameEn};
