import 'package:bakar_herbs/features/lookups/data/enums/unit_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  int? id;
  String? name;
  String? nameAr;
  String? nameEn;
  String? description;
  int? categoryId;
  String? categoryName;
  int? brandId;
  String? brandName;
  int? supplierId;
  String? supplierName;
  int? baseUnitId;
  String? baseUnitName;
  UnitType? baseUnitType;
  String? barcode;
  double? lastPurchaseCost;
  double? retailPrice;
  double? wholesalePrice;
  double? wholesaleMinQty;
  double? retailProfit;
  double? wholesaleProfit;
  bool? isActive;
  bool? priceReviewNeeded;
  List<String>? imageUrls;
  List<ProductPackModel>? packs;
  ProductOfferModel? offer;
  LastPurchaseModel? lastPurchase;

  ProductModel({
    this.id,
    this.name,
    this.nameAr,
    this.nameEn,
    this.description,
    this.categoryId,
    this.categoryName,
    this.brandId,
    this.brandName,
    this.supplierId,
    this.supplierName,
    this.baseUnitId,
    this.baseUnitName,
    this.baseUnitType,
    this.barcode,
    this.lastPurchaseCost,
    this.retailPrice,
    this.wholesalePrice,
    this.wholesaleMinQty,
    this.retailProfit,
    this.wholesaleProfit,
    this.isActive,
    this.priceReviewNeeded,
    this.imageUrls,
    this.packs,
    this.offer,
    this.lastPurchase,
  });

  // The packs with a wholesale price of their own, the smallest first
  List<ProductPackModel> get wholesalePacks =>
      [...?packs?.where((x) => x.hasOwnWholesalePrice == true)]
        ..sort((a, b) => a.baseQuantity!.compareTo(b.baseQuantity!));

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}

@JsonSerializable()
class ProductPackModel {
  int? id;
  int? unitId;
  String? unitName;
  int? smallerPackId;
  int? smallerIndex;
  double? qtyOfSmaller;
  double? baseQuantity;
  double? cost;
  double? retailPrice;
  double? wholesalePrice;
  double? wholesaleProfit;
  bool? hasOwnWholesalePrice;

  ProductPackModel({
    this.id,
    this.unitId,
    this.unitName,
    this.smallerPackId,
    this.smallerIndex,
    this.qtyOfSmaller,
    this.baseQuantity,
    this.cost,
    this.retailPrice,
    this.wholesalePrice,
    this.wholesaleProfit,
    this.hasOwnWholesalePrice,
  });

  factory ProductPackModel.fromJson(Map<String, dynamic> json) =>
      _$ProductPackModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProductPackModelToJson(this);
}

@JsonSerializable()
class ProductOfferModel {
  int? id;
  String? name;
  double? unitPrice;
  String? endsAt;

  ProductOfferModel({this.id, this.name, this.unitPrice, this.endsAt});

  factory ProductOfferModel.fromJson(Map<String, dynamic> json) =>
      _$ProductOfferModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProductOfferModelToJson(this);
}

@JsonSerializable()
class LastPurchaseModel {
  int? purchaseInvoiceId;
  String? invoiceDate;
  String? supplierName;
  double? unitCost;
  double? quantity;
  String? unitName;
  double? unitPrice;
  double? invoiceDiscount;

  LastPurchaseModel({
    this.purchaseInvoiceId,
    this.invoiceDate,
    this.supplierName,
    this.unitCost,
    this.quantity,
    this.unitName,
    this.unitPrice,
    this.invoiceDiscount,
  });

  factory LastPurchaseModel.fromJson(Map<String, dynamic> json) =>
      _$LastPurchaseModelFromJson(json);
  Map<String, dynamic> toJson() => _$LastPurchaseModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class ProductRequest {
  String? nameAr;
  String? nameEn;
  String? description;
  int? categoryId;
  int? brandId;
  int? supplierId;
  int? baseUnitId;
  double? lastPurchaseCost;
  double? retailPrice;
  double? wholesalePrice;
  double? wholesaleMinQty;
  bool? isActive;
  List<String>? imageUrls;
  List<ProductPackRequest>? packs;

  ProductRequest({
    this.nameAr,
    this.nameEn,
    this.description,
    this.categoryId,
    this.brandId,
    this.supplierId,
    this.baseUnitId,
    this.lastPurchaseCost,
    this.retailPrice,
    this.wholesalePrice,
    this.wholesaleMinQty,
    this.isActive,
    this.imageUrls,
    this.packs,
  });

  factory ProductRequest.fromJson(Map<String, dynamic> json) =>
      _$ProductRequestFromJson(json);
  Map<String, dynamic> toJson() => _$ProductRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class ProductPackRequest {
  int? id;
  int? unitId;
  double? qtyOfSmaller;
  int? smallerIndex;
  double? wholesalePrice;

  ProductPackRequest({
    this.id,
    this.unitId,
    this.qtyOfSmaller,
    this.smallerIndex,
    this.wholesalePrice,
  });

  factory ProductPackRequest.fromJson(Map<String, dynamic> json) =>
      _$ProductPackRequestFromJson(json);
  Map<String, dynamic> toJson() => _$ProductPackRequestToJson(this);
}
