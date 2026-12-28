// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierPaymentModel _$SupplierPaymentModelFromJson(
  Map<String, dynamic> json,
) => SupplierPaymentModel(
  id: (json['id'] as num?)?.toInt(),
  supplierId: (json['supplierId'] as num?)?.toInt(),
  supplierName: json['supplierName'] as String?,
  purchaseInvoiceId: (json['purchaseInvoiceId'] as num?)?.toInt(),
  purchaseInvoiceDate: json['purchaseInvoiceDate'] as String?,
  amount: (json['amount'] as num?)?.toDouble(),
  method: $enumDecodeNullable(_$PaymentMethodEnumMap, json['method']),
  paidAt: json['paidAt'] as String?,
  details: json['details'] as String?,
  createdByName: json['createdByName'] as String?,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$SupplierPaymentModelToJson(
  SupplierPaymentModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'supplierId': ?instance.supplierId,
  'supplierName': ?instance.supplierName,
  'purchaseInvoiceId': ?instance.purchaseInvoiceId,
  'purchaseInvoiceDate': ?instance.purchaseInvoiceDate,
  'amount': ?instance.amount,
  'method': ?_$PaymentMethodEnumMap[instance.method],
  'paidAt': ?instance.paidAt,
  'details': ?instance.details,
  'createdByName': ?instance.createdByName,
  'createdAt': ?instance.createdAt,
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.cash: 'Cash',
  PaymentMethod.wallet: 'Wallet',
  PaymentMethod.instapay: 'Instapay',
};

SupplierPaymentRequest _$SupplierPaymentRequestFromJson(
  Map<String, dynamic> json,
) => SupplierPaymentRequest(
  supplierId: (json['supplierId'] as num?)?.toInt(),
  purchaseInvoiceId: (json['purchaseInvoiceId'] as num?)?.toInt(),
  amount: (json['amount'] as num?)?.toDouble(),
  method: $enumDecodeNullable(_$PaymentMethodEnumMap, json['method']),
  paidAt: json['paidAt'] as String?,
  details: json['details'] as String?,
);

Map<String, dynamic> _$SupplierPaymentRequestToJson(
  SupplierPaymentRequest instance,
) => <String, dynamic>{
  'supplierId': ?instance.supplierId,
  'purchaseInvoiceId': ?instance.purchaseInvoiceId,
  'amount': ?instance.amount,
  'method': ?_$PaymentMethodEnumMap[instance.method],
  'paidAt': ?instance.paidAt,
  'details': ?instance.details,
};
