import 'package:bakar_herbs/features/suppliers/data/enums/payment_method.dart';
import 'package:json_annotation/json_annotation.dart';

part 'purchase_invoice_model.g.dart';

@JsonSerializable()
class PurchaseInvoiceModel {
  int? id;
  int? supplierId;
  String? supplierName;
  String? invoiceDate;
  String? summary;
  double? discountAmount;
  double? total;
  double? paidAmount;
  double? returnedAmount;
  double? refundedAmount;
  double? remaining;
  bool? isOpeningBalance;
  String? notes;
  List<PurchaseLineModel>? items;
  List<String>? imageUrls;
  String? createdByName;
  String? createdAt;

  PurchaseInvoiceModel({
    this.id,
    this.supplierId,
    this.supplierName,
    this.invoiceDate,
    this.summary,
    this.discountAmount,
    this.total,
    this.paidAmount,
    this.returnedAmount,
    this.refundedAmount,
    this.remaining,
    this.isOpeningBalance,
    this.notes,
    this.items,
    this.imageUrls,
    this.createdByName,
    this.createdAt,
  });

  factory PurchaseInvoiceModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseInvoiceModelFromJson(json);
  Map<String, dynamic> toJson() => _$PurchaseInvoiceModelToJson(this);
}

@JsonSerializable()
class PurchaseLineModel {
  int? id;
  int? productId;
  String? productName;
  int? productPackId;
  String? unitName;
  double? quantity;
  double? unitPrice;
  double? baseQuantity;
  double? baseUnitCost;
  double? lineTotal;
  String? expiryDate;

  PurchaseLineModel({
    this.id,
    this.productId,
    this.productName,
    this.productPackId,
    this.unitName,
    this.quantity,
    this.unitPrice,
    this.baseQuantity,
    this.baseUnitCost,
    this.lineTotal,
    this.expiryDate,
  });

  factory PurchaseLineModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseLineModelFromJson(json);
  Map<String, dynamic> toJson() => _$PurchaseLineModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class PurchaseInvoiceRequest {
  int? supplierId;
  String? invoiceDate;
  double? discountAmount;
  bool? isOpeningBalance;
  double? openingTotal;
  double? paidAmount;
  PaymentMethod? paymentMethod;
  String? notes;
  List<PurchaseLineRequest>? items;
  List<String>? imageUrls;

  PurchaseInvoiceRequest({
    this.supplierId,
    this.invoiceDate,
    this.discountAmount,
    this.isOpeningBalance,
    this.openingTotal,
    this.paidAmount,
    this.paymentMethod,
    this.notes,
    this.items,
    this.imageUrls,
  });

  factory PurchaseInvoiceRequest.fromJson(Map<String, dynamic> json) =>
      _$PurchaseInvoiceRequestFromJson(json);
  Map<String, dynamic> toJson() => _$PurchaseInvoiceRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class PurchaseLineRequest {
  int? productId;
  int? productPackId;
  double? quantity;
  double? unitPrice;
  String? expiryDate;

  PurchaseLineRequest({
    this.productId,
    this.productPackId,
    this.quantity,
    this.unitPrice,
    this.expiryDate,
  });

  factory PurchaseLineRequest.fromJson(Map<String, dynamic> json) =>
      _$PurchaseLineRequestFromJson(json);
  Map<String, dynamic> toJson() => _$PurchaseLineRequestToJson(this);
}

@JsonSerializable()
class SavePurchaseResultModel {
  int? id;
  List<CostAlertModel>? costAlerts;

  SavePurchaseResultModel({this.id, this.costAlerts});

  factory SavePurchaseResultModel.fromJson(Map<String, dynamic> json) =>
      _$SavePurchaseResultModelFromJson(json);
  Map<String, dynamic> toJson() => _$SavePurchaseResultModelToJson(this);
}

@JsonSerializable()
class CostAlertModel {
  int? productId;
  String? productName;
  double? oldCost;
  double? newCost;
  double? retailPrice;
  double? wholesalePrice;

  CostAlertModel({
    this.productId,
    this.productName,
    this.oldCost,
    this.newCost,
    this.retailPrice,
    this.wholesalePrice,
  });

  factory CostAlertModel.fromJson(Map<String, dynamic> json) =>
      _$CostAlertModelFromJson(json);
  Map<String, dynamic> toJson() => _$CostAlertModelToJson(this);
}
