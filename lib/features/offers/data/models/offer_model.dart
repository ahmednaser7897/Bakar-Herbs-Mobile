import 'package:bakar_herbs/features/offers/data/enums/offer_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'offer_model.g.dart';

@JsonSerializable()
class OfferModel {
  int? id;
  String? name;
  String? nameAr;
  String? nameEn;
  OfferType? type;
  double? discountPercent;
  double? price;
  String? startsAt;
  String? endsAt;
  bool? isActive;
  String? state;
  double? normalPrice;
  double? offerPrice;
  double? cost;
  bool? isBelowCost;
  List<OfferItemModel>? items;

  OfferModel({
    this.id,
    this.name,
    this.nameAr,
    this.nameEn,
    this.type,
    this.discountPercent,
    this.price,
    this.startsAt,
    this.endsAt,
    this.isActive,
    this.state,
    this.normalPrice,
    this.offerPrice,
    this.cost,
    this.isBelowCost,
    this.items,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) =>
      _$OfferModelFromJson(json);
  Map<String, dynamic> toJson() => _$OfferModelToJson(this);
}

@JsonSerializable()
class OfferItemModel {
  int? productId;
  String? productName;
  String? unitName;
  double? baseQuantity;
  double? retailPrice;
  double? lastPurchaseCost;

  OfferItemModel({
    this.productId,
    this.productName,
    this.unitName,
    this.baseQuantity,
    this.retailPrice,
    this.lastPurchaseCost,
  });

  factory OfferItemModel.fromJson(Map<String, dynamic> json) =>
      _$OfferItemModelFromJson(json);
  Map<String, dynamic> toJson() => _$OfferItemModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class OfferRequest {
  String? nameAr;
  String? nameEn;
  OfferType? type;
  double? discountPercent;
  double? price;
  String? startsAt;
  String? endsAt;
  bool? isActive;
  List<OfferItemRequest>? items;

  OfferRequest({
    this.nameAr,
    this.nameEn,
    this.type,
    this.discountPercent,
    this.price,
    this.startsAt,
    this.endsAt,
    this.isActive,
    this.items,
  });

  factory OfferRequest.fromJson(Map<String, dynamic> json) =>
      _$OfferRequestFromJson(json);
  Map<String, dynamic> toJson() => _$OfferRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class OfferItemRequest {
  int? productId;
  double? baseQuantity;

  OfferItemRequest({this.productId, this.baseQuantity});

  factory OfferItemRequest.fromJson(Map<String, dynamic> json) =>
      _$OfferItemRequestFromJson(json);
  Map<String, dynamic> toJson() => _$OfferItemRequestToJson(this);
}
