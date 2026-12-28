// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_invoice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerInvoiceModel _$CustomerInvoiceModelFromJson(
  Map<String, dynamic> json,
) => CustomerInvoiceModel(
  id: (json['id'] as num?)?.toInt(),
  invoiceNumber: (json['invoiceNumber'] as num?)?.toInt(),
  invoiceDate: json['invoiceDate'] as String?,
  customerName: json['customerName'] as String?,
  subtotal: (json['subtotal'] as num?)?.toDouble(),
  discountAmount: (json['discountAmount'] as num?)?.toDouble(),
  total: (json['total'] as num?)?.toDouble(),
  isBelowCost: json['isBelowCost'] as bool?,
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => CustomerLineModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdByName: json['createdByName'] as String?,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$CustomerInvoiceModelToJson(
  CustomerInvoiceModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'invoiceNumber': ?instance.invoiceNumber,
  'invoiceDate': ?instance.invoiceDate,
  'customerName': ?instance.customerName,
  'subtotal': ?instance.subtotal,
  'discountAmount': ?instance.discountAmount,
  'total': ?instance.total,
  'isBelowCost': ?instance.isBelowCost,
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
  'createdByName': ?instance.createdByName,
  'createdAt': ?instance.createdAt,
};

CustomerLineModel _$CustomerLineModelFromJson(Map<String, dynamic> json) =>
    CustomerLineModel(
      id: (json['id'] as num?)?.toInt(),
      productId: (json['productId'] as num?)?.toInt(),
      offerId: (json['offerId'] as num?)?.toInt(),
      itemName: json['itemName'] as String?,
      unitName: json['unitName'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      baseQuantity: (json['baseQuantity'] as num?)?.toDouble(),
      unitPrice: (json['unitPrice'] as num?)?.toDouble(),
      priceType: $enumDecodeNullable(_$PriceTypeEnumMap, json['priceType']),
      lineTotal: (json['lineTotal'] as num?)?.toDouble(),
      isBelowCost: json['isBelowCost'] as bool?,
    );

Map<String, dynamic> _$CustomerLineModelToJson(CustomerLineModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'productId': ?instance.productId,
      'offerId': ?instance.offerId,
      'itemName': ?instance.itemName,
      'unitName': ?instance.unitName,
      'quantity': ?instance.quantity,
      'baseQuantity': ?instance.baseQuantity,
      'unitPrice': ?instance.unitPrice,
      'priceType': ?_$PriceTypeEnumMap[instance.priceType],
      'lineTotal': ?instance.lineTotal,
      'isBelowCost': ?instance.isBelowCost,
    };

const _$PriceTypeEnumMap = {
  PriceType.retail: 'Retail',
  PriceType.wholesale: 'Wholesale',
  PriceType.offer: 'Offer',
  PriceType.manual: 'Manual',
};

CustomerInvoiceRequest _$CustomerInvoiceRequestFromJson(
  Map<String, dynamic> json,
) => CustomerInvoiceRequest(
  invoiceDate: json['invoiceDate'] as String?,
  customerName: json['customerName'] as String?,
  discountAmount: (json['discountAmount'] as num?)?.toDouble(),
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => CustomerLineRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CustomerInvoiceRequestToJson(
  CustomerInvoiceRequest instance,
) => <String, dynamic>{
  'invoiceDate': ?instance.invoiceDate,
  'customerName': ?instance.customerName,
  'discountAmount': ?instance.discountAmount,
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
};

CustomerLineRequest _$CustomerLineRequestFromJson(Map<String, dynamic> json) =>
    CustomerLineRequest(
      productId: (json['productId'] as num?)?.toInt(),
      productPackId: (json['productPackId'] as num?)?.toInt(),
      offerId: (json['offerId'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toDouble(),
      amount: (json['amount'] as num?)?.toDouble(),
      manualUnitPrice: (json['manualUnitPrice'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CustomerLineRequestToJson(
  CustomerLineRequest instance,
) => <String, dynamic>{
  'productId': ?instance.productId,
  'productPackId': ?instance.productPackId,
  'offerId': ?instance.offerId,
  'quantity': ?instance.quantity,
  'amount': ?instance.amount,
  'manualUnitPrice': ?instance.manualUnitPrice,
};
