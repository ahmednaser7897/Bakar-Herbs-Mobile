// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierModel _$SupplierModelFromJson(Map<String, dynamic> json) =>
    SupplierModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      notes: json['notes'] as String?,
      invoicesTotal: (json['invoicesTotal'] as num?)?.toDouble(),
      paidTotal: (json['paidTotal'] as num?)?.toDouble(),
      returnsTotal: (json['returnsTotal'] as num?)?.toDouble(),
      refundsTotal: (json['refundsTotal'] as num?)?.toDouble(),
      remaining: (json['remaining'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$SupplierModelToJson(SupplierModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'phone': ?instance.phone,
      'notes': ?instance.notes,
      'invoicesTotal': ?instance.invoicesTotal,
      'paidTotal': ?instance.paidTotal,
      'returnsTotal': ?instance.returnsTotal,
      'refundsTotal': ?instance.refundsTotal,
      'remaining': ?instance.remaining,
    };

SupplierRequest _$SupplierRequestFromJson(Map<String, dynamic> json) =>
    SupplierRequest(
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$SupplierRequestToJson(SupplierRequest instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'phone': ?instance.phone,
      'notes': ?instance.notes,
    };
