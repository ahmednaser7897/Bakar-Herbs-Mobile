// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_invoice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PurchaseInvoiceModel _$PurchaseInvoiceModelFromJson(
  Map<String, dynamic> json,
) => PurchaseInvoiceModel(
  id: (json['id'] as num?)?.toInt(),
  supplierId: (json['supplierId'] as num?)?.toInt(),
  supplierName: json['supplierName'] as String?,
  invoiceDate: json['invoiceDate'] as String?,
  summary: json['summary'] as String?,
  discountAmount: (json['discountAmount'] as num?)?.toDouble(),
  total: (json['total'] as num?)?.toDouble(),
  paidAmount: (json['paidAmount'] as num?)?.toDouble(),
  returnedAmount: (json['returnedAmount'] as num?)?.toDouble(),
  refundedAmount: (json['refundedAmount'] as num?)?.toDouble(),
  remaining: (json['remaining'] as num?)?.toDouble(),
  isOpeningBalance: json['isOpeningBalance'] as bool?,
  notes: json['notes'] as String?,
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => PurchaseLineModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  imageUrls: (json['imageUrls'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  createdByName: json['createdByName'] as String?,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$PurchaseInvoiceModelToJson(
  PurchaseInvoiceModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'supplierId': ?instance.supplierId,
  'supplierName': ?instance.supplierName,
  'invoiceDate': ?instance.invoiceDate,
  'summary': ?instance.summary,
  'discountAmount': ?instance.discountAmount,
  'total': ?instance.total,
  'paidAmount': ?instance.paidAmount,
  'returnedAmount': ?instance.returnedAmount,
  'refundedAmount': ?instance.refundedAmount,
  'remaining': ?instance.remaining,
  'isOpeningBalance': ?instance.isOpeningBalance,
  'notes': ?instance.notes,
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
  'imageUrls': ?instance.imageUrls,
  'createdByName': ?instance.createdByName,
  'createdAt': ?instance.createdAt,
};

PurchaseLineModel _$PurchaseLineModelFromJson(Map<String, dynamic> json) =>
    PurchaseLineModel(
      id: (json['id'] as num?)?.toInt(),
      productId: (json['productId'] as num?)?.toInt(),
      productName: json['productName'] as String?,
      productPackId: (json['productPackId'] as num?)?.toInt(),
      unitName: json['unitName'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      unitPrice: (json['unitPrice'] as num?)?.toDouble(),
      baseQuantity: (json['baseQuantity'] as num?)?.toDouble(),
      baseUnitCost: (json['baseUnitCost'] as num?)?.toDouble(),
      lineTotal: (json['lineTotal'] as num?)?.toDouble(),
      expiryDate: json['expiryDate'] as String?,
      prices: json['prices'] == null
          ? null
          : UpdatePricesRequest.fromJson(
              json['prices'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PurchaseLineModelToJson(PurchaseLineModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'productId': ?instance.productId,
      'productName': ?instance.productName,
      'productPackId': ?instance.productPackId,
      'unitName': ?instance.unitName,
      'quantity': ?instance.quantity,
      'unitPrice': ?instance.unitPrice,
      'baseQuantity': ?instance.baseQuantity,
      'baseUnitCost': ?instance.baseUnitCost,
      'lineTotal': ?instance.lineTotal,
      'expiryDate': ?instance.expiryDate,
      'prices': ?instance.prices?.toJson(),
    };

PurchaseInvoiceRequest _$PurchaseInvoiceRequestFromJson(
  Map<String, dynamic> json,
) => PurchaseInvoiceRequest(
  supplierId: (json['supplierId'] as num?)?.toInt(),
  invoiceDate: json['invoiceDate'] as String?,
  discountAmount: (json['discountAmount'] as num?)?.toDouble(),
  isOpeningBalance: json['isOpeningBalance'] as bool?,
  openingTotal: (json['openingTotal'] as num?)?.toDouble(),
  paidAmount: (json['paidAmount'] as num?)?.toDouble(),
  paymentMethod: $enumDecodeNullable(
    _$PaymentMethodEnumMap,
    json['paymentMethod'],
  ),
  notes: json['notes'] as String?,
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => PurchaseLineRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  imageUrls: (json['imageUrls'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$PurchaseInvoiceRequestToJson(
  PurchaseInvoiceRequest instance,
) => <String, dynamic>{
  'supplierId': ?instance.supplierId,
  'invoiceDate': ?instance.invoiceDate,
  'discountAmount': ?instance.discountAmount,
  'isOpeningBalance': ?instance.isOpeningBalance,
  'openingTotal': ?instance.openingTotal,
  'paidAmount': ?instance.paidAmount,
  'paymentMethod': ?_$PaymentMethodEnumMap[instance.paymentMethod],
  'notes': ?instance.notes,
  'items': ?instance.items?.map((e) => e.toJson()).toList(),
  'imageUrls': ?instance.imageUrls,
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.cash: 'Cash',
  PaymentMethod.wallet: 'Wallet',
  PaymentMethod.instapay: 'Instapay',
};

PurchaseLineRequest _$PurchaseLineRequestFromJson(Map<String, dynamic> json) =>
    PurchaseLineRequest(
      productId: (json['productId'] as num?)?.toInt(),
      productPackId: (json['productPackId'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toDouble(),
      unitPrice: (json['unitPrice'] as num?)?.toDouble(),
      expiryDate: json['expiryDate'] as String?,
      prices: json['prices'] == null
          ? null
          : UpdatePricesRequest.fromJson(
              json['prices'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PurchaseLineRequestToJson(
  PurchaseLineRequest instance,
) => <String, dynamic>{
  'productId': ?instance.productId,
  'productPackId': ?instance.productPackId,
  'quantity': ?instance.quantity,
  'unitPrice': ?instance.unitPrice,
  'expiryDate': ?instance.expiryDate,
  'prices': ?instance.prices?.toJson(),
};

UpdatePricesRequest _$UpdatePricesRequestFromJson(Map<String, dynamic> json) =>
    UpdatePricesRequest(
      retailPrice: (json['retailPrice'] as num?)?.toDouble(),
      wholesalePrice: (json['wholesalePrice'] as num?)?.toDouble(),
      packs: (json['packs'] as List<dynamic>?)
          ?.map(
            (e) => UpdatePackPriceRequest.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$UpdatePricesRequestToJson(
  UpdatePricesRequest instance,
) => <String, dynamic>{
  'retailPrice': ?instance.retailPrice,
  'wholesalePrice': ?instance.wholesalePrice,
  'packs': ?instance.packs?.map((e) => e.toJson()).toList(),
};

UpdatePackPriceRequest _$UpdatePackPriceRequestFromJson(
  Map<String, dynamic> json,
) => UpdatePackPriceRequest(
  id: (json['id'] as num?)?.toInt(),
  wholesalePrice: (json['wholesalePrice'] as num?)?.toDouble(),
);

Map<String, dynamic> _$UpdatePackPriceRequestToJson(
  UpdatePackPriceRequest instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'wholesalePrice': ?instance.wholesalePrice,
};

SavePurchaseResultModel _$SavePurchaseResultModelFromJson(
  Map<String, dynamic> json,
) => SavePurchaseResultModel(
  id: (json['id'] as num?)?.toInt(),
  costAlerts: (json['costAlerts'] as List<dynamic>?)
      ?.map((e) => CostAlertModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SavePurchaseResultModelToJson(
  SavePurchaseResultModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'costAlerts': ?instance.costAlerts?.map((e) => e.toJson()).toList(),
};

CostAlertModel _$CostAlertModelFromJson(Map<String, dynamic> json) =>
    CostAlertModel(
      productId: (json['productId'] as num?)?.toInt(),
      productName: json['productName'] as String?,
      oldCost: (json['oldCost'] as num?)?.toDouble(),
      newCost: (json['newCost'] as num?)?.toDouble(),
      retailPrice: (json['retailPrice'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CostAlertModelToJson(CostAlertModel instance) =>
    <String, dynamic>{
      'productId': ?instance.productId,
      'productName': ?instance.productName,
      'oldCost': ?instance.oldCost,
      'newCost': ?instance.newCost,
      'retailPrice': ?instance.retailPrice,
    };
