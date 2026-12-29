// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  nameAr: json['nameAr'] as String?,
  nameEn: json['nameEn'] as String?,
  description: json['description'] as String?,
  categoryId: (json['categoryId'] as num?)?.toInt(),
  categoryName: json['categoryName'] as String?,
  brandId: (json['brandId'] as num?)?.toInt(),
  brandName: json['brandName'] as String?,
  supplierId: (json['supplierId'] as num?)?.toInt(),
  supplierName: json['supplierName'] as String?,
  baseUnitId: (json['baseUnitId'] as num?)?.toInt(),
  baseUnitName: json['baseUnitName'] as String?,
  baseUnitType: $enumDecodeNullable(_$UnitTypeEnumMap, json['baseUnitType']),
  barcode: json['barcode'] as String?,
  lastPurchaseCost: (json['lastPurchaseCost'] as num?)?.toDouble(),
  retailPrice: (json['retailPrice'] as num?)?.toDouble(),
  wholesalePrice: (json['wholesalePrice'] as num?)?.toDouble(),
  wholesaleMinQty: (json['wholesaleMinQty'] as num?)?.toDouble(),
  retailProfit: (json['retailProfit'] as num?)?.toDouble(),
  wholesaleProfit: (json['wholesaleProfit'] as num?)?.toDouble(),
  isActive: json['isActive'] as bool?,
  priceReviewNeeded: json['priceReviewNeeded'] as bool?,
  imageUrls: (json['imageUrls'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  packs: (json['packs'] as List<dynamic>?)
      ?.map((e) => ProductPackModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  offer: json['offer'] == null
      ? null
      : ProductOfferModel.fromJson(json['offer'] as Map<String, dynamic>),
  lastPurchase: json['lastPurchase'] == null
      ? null
      : LastPurchaseModel.fromJson(
          json['lastPurchase'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'nameAr': ?instance.nameAr,
      'nameEn': ?instance.nameEn,
      'description': ?instance.description,
      'categoryId': ?instance.categoryId,
      'categoryName': ?instance.categoryName,
      'brandId': ?instance.brandId,
      'brandName': ?instance.brandName,
      'supplierId': ?instance.supplierId,
      'supplierName': ?instance.supplierName,
      'baseUnitId': ?instance.baseUnitId,
      'baseUnitName': ?instance.baseUnitName,
      'baseUnitType': ?_$UnitTypeEnumMap[instance.baseUnitType],
      'barcode': ?instance.barcode,
      'lastPurchaseCost': ?instance.lastPurchaseCost,
      'retailPrice': ?instance.retailPrice,
      'wholesalePrice': ?instance.wholesalePrice,
      'wholesaleMinQty': ?instance.wholesaleMinQty,
      'retailProfit': ?instance.retailProfit,
      'wholesaleProfit': ?instance.wholesaleProfit,
      'isActive': ?instance.isActive,
      'priceReviewNeeded': ?instance.priceReviewNeeded,
      'imageUrls': ?instance.imageUrls,
      'packs': ?instance.packs?.map((e) => e.toJson()).toList(),
      'offer': ?instance.offer?.toJson(),
      'lastPurchase': ?instance.lastPurchase?.toJson(),
    };

const _$UnitTypeEnumMap = {
  UnitType.weight: 'Weight',
  UnitType.piece: 'Piece',
  UnitType.pack: 'Pack',
};

ProductPackModel _$ProductPackModelFromJson(Map<String, dynamic> json) =>
    ProductPackModel(
      id: (json['id'] as num?)?.toInt(),
      unitId: (json['unitId'] as num?)?.toInt(),
      unitName: json['unitName'] as String?,
      smallerPackId: (json['smallerPackId'] as num?)?.toInt(),
      smallerIndex: (json['smallerIndex'] as num?)?.toInt(),
      qtyOfSmaller: (json['qtyOfSmaller'] as num?)?.toDouble(),
      baseQuantity: (json['baseQuantity'] as num?)?.toDouble(),
      cost: (json['cost'] as num?)?.toDouble(),
      retailPrice: (json['retailPrice'] as num?)?.toDouble(),
      wholesalePrice: (json['wholesalePrice'] as num?)?.toDouble(),
      wholesaleProfit: (json['wholesaleProfit'] as num?)?.toDouble(),
      hasOwnWholesalePrice: json['hasOwnWholesalePrice'] as bool?,
    );

Map<String, dynamic> _$ProductPackModelToJson(ProductPackModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'unitId': ?instance.unitId,
      'unitName': ?instance.unitName,
      'smallerPackId': ?instance.smallerPackId,
      'smallerIndex': ?instance.smallerIndex,
      'qtyOfSmaller': ?instance.qtyOfSmaller,
      'baseQuantity': ?instance.baseQuantity,
      'cost': ?instance.cost,
      'retailPrice': ?instance.retailPrice,
      'wholesalePrice': ?instance.wholesalePrice,
      'wholesaleProfit': ?instance.wholesaleProfit,
      'hasOwnWholesalePrice': ?instance.hasOwnWholesalePrice,
    };

ProductOfferModel _$ProductOfferModelFromJson(Map<String, dynamic> json) =>
    ProductOfferModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      unitPrice: (json['unitPrice'] as num?)?.toDouble(),
      endsAt: json['endsAt'] as String?,
    );

Map<String, dynamic> _$ProductOfferModelToJson(ProductOfferModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'unitPrice': ?instance.unitPrice,
      'endsAt': ?instance.endsAt,
    };

LastPurchaseModel _$LastPurchaseModelFromJson(Map<String, dynamic> json) =>
    LastPurchaseModel(
      purchaseInvoiceId: (json['purchaseInvoiceId'] as num?)?.toInt(),
      invoiceDate: json['invoiceDate'] as String?,
      supplierName: json['supplierName'] as String?,
      unitCost: (json['unitCost'] as num?)?.toDouble(),
      quantity: (json['quantity'] as num?)?.toDouble(),
      unitName: json['unitName'] as String?,
      unitPrice: (json['unitPrice'] as num?)?.toDouble(),
      invoiceDiscount: (json['invoiceDiscount'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$LastPurchaseModelToJson(LastPurchaseModel instance) =>
    <String, dynamic>{
      'purchaseInvoiceId': ?instance.purchaseInvoiceId,
      'invoiceDate': ?instance.invoiceDate,
      'supplierName': ?instance.supplierName,
      'unitCost': ?instance.unitCost,
      'quantity': ?instance.quantity,
      'unitName': ?instance.unitName,
      'unitPrice': ?instance.unitPrice,
      'invoiceDiscount': ?instance.invoiceDiscount,
    };

ProductRequest _$ProductRequestFromJson(Map<String, dynamic> json) =>
    ProductRequest(
      nameAr: json['nameAr'] as String?,
      nameEn: json['nameEn'] as String?,
      description: json['description'] as String?,
      categoryId: (json['categoryId'] as num?)?.toInt(),
      brandId: (json['brandId'] as num?)?.toInt(),
      supplierId: (json['supplierId'] as num?)?.toInt(),
      baseUnitId: (json['baseUnitId'] as num?)?.toInt(),
      lastPurchaseCost: (json['lastPurchaseCost'] as num?)?.toDouble(),
      retailPrice: (json['retailPrice'] as num?)?.toDouble(),
      wholesalePrice: (json['wholesalePrice'] as num?)?.toDouble(),
      wholesaleMinQty: (json['wholesaleMinQty'] as num?)?.toDouble(),
      isActive: json['isActive'] as bool?,
      imageUrls: (json['imageUrls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      packs: (json['packs'] as List<dynamic>?)
          ?.map((e) => ProductPackRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductRequestToJson(ProductRequest instance) =>
    <String, dynamic>{
      'nameAr': ?instance.nameAr,
      'nameEn': ?instance.nameEn,
      'description': ?instance.description,
      'categoryId': ?instance.categoryId,
      'brandId': ?instance.brandId,
      'supplierId': ?instance.supplierId,
      'baseUnitId': ?instance.baseUnitId,
      'lastPurchaseCost': ?instance.lastPurchaseCost,
      'retailPrice': ?instance.retailPrice,
      'wholesalePrice': ?instance.wholesalePrice,
      'wholesaleMinQty': ?instance.wholesaleMinQty,
      'isActive': ?instance.isActive,
      'imageUrls': ?instance.imageUrls,
      'packs': ?instance.packs?.map((e) => e.toJson()).toList(),
    };

ProductPackRequest _$ProductPackRequestFromJson(Map<String, dynamic> json) =>
    ProductPackRequest(
      id: (json['id'] as num?)?.toInt(),
      unitId: (json['unitId'] as num?)?.toInt(),
      qtyOfSmaller: (json['qtyOfSmaller'] as num?)?.toDouble(),
      smallerIndex: (json['smallerIndex'] as num?)?.toInt(),
      wholesalePrice: (json['wholesalePrice'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$ProductPackRequestToJson(ProductPackRequest instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'unitId': ?instance.unitId,
      'qtyOfSmaller': ?instance.qtyOfSmaller,
      'smallerIndex': ?instance.smallerIndex,
      'wholesalePrice': ?instance.wholesalePrice,
    };
