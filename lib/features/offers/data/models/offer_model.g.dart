// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfferModel _$OfferModelFromJson(Map<String, dynamic> json) => OfferModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  nameAr: json['nameAr'] as String?,
  nameEn: json['nameEn'] as String?,
  type: $enumDecodeNullable(_$OfferTypeEnumMap, json['type']),
  discountPercent: (json['discountPercent'] as num?)?.toDouble(),
  price: (json['price'] as num?)?.toDouble(),
  startsAt: json['startsAt'] as String?,
  endsAt: json['endsAt'] as String?,
  isActive: json['isActive'] as bool?,
  state: json['state'] as String?,
  normalPrice: (json['normalPrice'] as num?)?.toDouble(),
  offerPrice: (json['offerPrice'] as num?)?.toDouble(),
  cost: (json['cost'] as num?)?.toDouble(),
  isBelowCost: json['isBelowCost'] as bool?,
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => OfferItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OfferModelToJson(OfferModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'nameAr': ?instance.nameAr,
      'nameEn': ?instance.nameEn,
      'type': ?_$OfferTypeEnumMap[instance.type],
      'discountPercent': ?instance.discountPercent,
      'price': ?instance.price,
      'startsAt': ?instance.startsAt,
      'endsAt': ?instance.endsAt,
      'isActive': ?instance.isActive,
      'state': ?instance.state,
      'normalPrice': ?instance.normalPrice,
      'offerPrice': ?instance.offerPrice,
      'cost': ?instance.cost,
      'isBelowCost': ?instance.isBelowCost,
      'items': ?instance.items?.map((e) => e.toJson()).toList(),
    };

const _$OfferTypeEnumMap = {
  OfferType.percent: 'Percent',
  OfferType.price: 'Price',
  OfferType.bundle: 'Bundle',
};

OfferItemModel _$OfferItemModelFromJson(Map<String, dynamic> json) =>
    OfferItemModel(
      productId: (json['productId'] as num?)?.toInt(),
      productName: json['productName'] as String?,
      unitName: json['unitName'] as String?,
      baseQuantity: (json['baseQuantity'] as num?)?.toDouble(),
      retailPrice: (json['retailPrice'] as num?)?.toDouble(),
      lastPurchaseCost: (json['lastPurchaseCost'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$OfferItemModelToJson(OfferItemModel instance) =>
    <String, dynamic>{
      'productId': ?instance.productId,
      'productName': ?instance.productName,
      'unitName': ?instance.unitName,
      'baseQuantity': ?instance.baseQuantity,
      'retailPrice': ?instance.retailPrice,
      'lastPurchaseCost': ?instance.lastPurchaseCost,
    };

OfferRequest _$OfferRequestFromJson(Map<String, dynamic> json) => OfferRequest(
  nameAr: json['nameAr'] as String?,
  nameEn: json['nameEn'] as String?,
  type: $enumDecodeNullable(_$OfferTypeEnumMap, json['type']),
  discountPercent: (json['discountPercent'] as num?)?.toDouble(),
  price: (json['price'] as num?)?.toDouble(),
  startsAt: json['startsAt'] as String?,
  endsAt: json['endsAt'] as String?,
  isActive: json['isActive'] as bool?,
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => OfferItemRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$OfferRequestToJson(OfferRequest instance) =>
    <String, dynamic>{
      'nameAr': ?instance.nameAr,
      'nameEn': ?instance.nameEn,
      'type': ?_$OfferTypeEnumMap[instance.type],
      'discountPercent': ?instance.discountPercent,
      'price': ?instance.price,
      'startsAt': ?instance.startsAt,
      'endsAt': ?instance.endsAt,
      'isActive': ?instance.isActive,
      'items': ?instance.items?.map((e) => e.toJson()).toList(),
    };

OfferItemRequest _$OfferItemRequestFromJson(Map<String, dynamic> json) =>
    OfferItemRequest(
      productId: (json['productId'] as num?)?.toInt(),
      baseQuantity: (json['baseQuantity'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$OfferItemRequestToJson(OfferItemRequest instance) =>
    <String, dynamic>{
      'productId': ?instance.productId,
      'baseQuantity': ?instance.baseQuantity,
    };
