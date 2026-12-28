// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shortage_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShortageModel _$ShortageModelFromJson(Map<String, dynamic> json) =>
    ShortageModel(
      id: (json['id'] as num?)?.toInt(),
      type: $enumDecodeNullable(_$ShortageTypeEnumMap, json['type']),
      productId: (json['productId'] as num?)?.toInt(),
      name: json['name'] as String?,
      itemName: json['itemName'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      unitId: (json['unitId'] as num?)?.toInt(),
      unitName: json['unitName'] as String?,
      supplierId: (json['supplierId'] as num?)?.toInt(),
      supplierName: json['supplierName'] as String?,
      notes: json['notes'] as String?,
      resolvedByInvoiceId: (json['resolvedByInvoiceId'] as num?)?.toInt(),
      resolvedAt: json['resolvedAt'] as String?,
      createdByName: json['createdByName'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$ShortageModelToJson(ShortageModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'type': ?_$ShortageTypeEnumMap[instance.type],
      'productId': ?instance.productId,
      'name': ?instance.name,
      'itemName': ?instance.itemName,
      'quantity': ?instance.quantity,
      'unitId': ?instance.unitId,
      'unitName': ?instance.unitName,
      'supplierId': ?instance.supplierId,
      'supplierName': ?instance.supplierName,
      'notes': ?instance.notes,
      'resolvedByInvoiceId': ?instance.resolvedByInvoiceId,
      'resolvedAt': ?instance.resolvedAt,
      'createdByName': ?instance.createdByName,
      'createdAt': ?instance.createdAt,
    };

const _$ShortageTypeEnumMap = {
  ShortageType.lowStock: 'LowStock',
  ShortageType.newItem: 'NewItem',
};

ShortageRequest _$ShortageRequestFromJson(Map<String, dynamic> json) =>
    ShortageRequest(
      type: $enumDecodeNullable(_$ShortageTypeEnumMap, json['type']),
      productId: (json['productId'] as num?)?.toInt(),
      itemName: json['itemName'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      unitId: (json['unitId'] as num?)?.toInt(),
      supplierId: (json['supplierId'] as num?)?.toInt(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$ShortageRequestToJson(ShortageRequest instance) =>
    <String, dynamic>{
      'type': ?_$ShortageTypeEnumMap[instance.type],
      'productId': ?instance.productId,
      'itemName': ?instance.itemName,
      'quantity': ?instance.quantity,
      'unitId': ?instance.unitId,
      'supplierId': ?instance.supplierId,
      'notes': ?instance.notes,
    };
