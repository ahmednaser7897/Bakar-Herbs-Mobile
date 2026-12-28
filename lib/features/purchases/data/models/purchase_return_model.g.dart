// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_return_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseReturnModel _$PurchaseReturnModelFromJson(Map<String, dynamic> json) =>
    PurchaseReturnModel(
      id: (json['id'] as num?)?.toInt(),
      supplierId: (json['supplierId'] as num?)?.toInt(),
      supplierName: json['supplierName'] as String?,
      purchaseInvoiceId: (json['purchaseInvoiceId'] as num?)?.toInt(),
      purchaseInvoiceDate: json['purchaseInvoiceDate'] as String?,
      returnDate: json['returnDate'] as String?,
      total: (json['total'] as num?)?.toDouble(),
      refundAmount: (json['refundAmount'] as num?)?.toDouble(),
      refundMethod: $enumDecodeNullable(
        _$PaymentMethodEnumMap,
        json['refundMethod'],
      ),
      notes: json['notes'] as String?,
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => PurchaseLineModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdByName: json['createdByName'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$PurchaseReturnModelToJson(
  PurchaseReturnModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'supplierId': ?instance.supplierId,
  'supplierName': ?instance.supplierName,
  'purchaseInvoiceId': ?instance.purchaseInvoiceId,
  'purchaseInvoiceDate': ?instance.purchaseInvoiceDate,
  'returnDate': ?instance.returnDate,
  'total': ?instance.total,
  'refundAmount': ?instance.refundAmount,
  'refundMethod': ?_$PaymentMethodEnumMap[instance.refundMethod],
  'notes': ?instance.notes,
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
  'createdByName': ?instance.createdByName,
  'createdAt': ?instance.createdAt,
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.cash: 'Cash',
  PaymentMethod.wallet: 'Wallet',
  PaymentMethod.instapay: 'Instapay',
};

PurchaseReturnRequest _$PurchaseReturnRequestFromJson(
  Map<String, dynamic> json,
) => PurchaseReturnRequest(
  supplierId: (json['supplierId'] as num?)?.toInt(),
  purchaseInvoiceId: (json['purchaseInvoiceId'] as num?)?.toInt(),
  returnDate: json['returnDate'] as String?,
  refundAmount: (json['refundAmount'] as num?)?.toDouble(),
  refundMethod: $enumDecodeNullable(
    _$PaymentMethodEnumMap,
    json['refundMethod'],
  ),
  notes: json['notes'] as String?,
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => PurchaseLineRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PurchaseReturnRequestToJson(
  PurchaseReturnRequest instance,
) => <String, dynamic>{
  'supplierId': ?instance.supplierId,
  'purchaseInvoiceId': ?instance.purchaseInvoiceId,
  'returnDate': ?instance.returnDate,
  'refundAmount': ?instance.refundAmount,
  'refundMethod': ?_$PaymentMethodEnumMap[instance.refundMethod],
  'notes': ?instance.notes,
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
};
