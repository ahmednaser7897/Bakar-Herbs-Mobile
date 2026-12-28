import 'package:bakar_herbs/features/customer_invoices/data/enums/price_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'customer_invoice_model.g.dart';

@JsonSerializable()
class CustomerInvoiceModel {
  int? id;
  int? invoiceNumber;
  String? invoiceDate;
  String? customerName;
  double? subtotal;
  double? discountAmount;
  double? total;
  bool? isBelowCost;
  List<CustomerLineModel>? items;
  String? createdByName;
  String? createdAt;

  CustomerInvoiceModel({
    this.id,
    this.invoiceNumber,
    this.invoiceDate,
    this.customerName,
    this.subtotal,
    this.discountAmount,
    this.total,
    this.isBelowCost,
    this.items,
    this.createdByName,
    this.createdAt,
  });

  factory CustomerInvoiceModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerInvoiceModelFromJson(json);
  Map<String, dynamic> toJson() => _$CustomerInvoiceModelToJson(this);
}

@JsonSerializable()
class CustomerLineModel {
  int? id;
  int? productId;
  int? offerId;
  String? itemName;
  String? unitName;
  double? quantity;
  double? baseQuantity;
  double? unitPrice;
  PriceType? priceType;
  double? lineTotal;
  bool? isBelowCost;

  CustomerLineModel({
    this.id,
    this.productId,
    this.offerId,
    this.itemName,
    this.unitName,
    this.quantity,
    this.baseQuantity,
    this.unitPrice,
    this.priceType,
    this.lineTotal,
    this.isBelowCost,
  });

  factory CustomerLineModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerLineModelFromJson(json);
  Map<String, dynamic> toJson() => _$CustomerLineModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class CustomerInvoiceRequest {
  String? invoiceDate;
  String? customerName;
  double? discountAmount;
  List<CustomerLineRequest>? items;

  CustomerInvoiceRequest({
    this.invoiceDate,
    this.customerName,
    this.discountAmount,
    this.items,
  });

  factory CustomerInvoiceRequest.fromJson(Map<String, dynamic> json) =>
      _$CustomerInvoiceRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CustomerInvoiceRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class CustomerLineRequest {
  int? productId;
  int? productPackId;
  int? offerId;
  double? quantity;
  double? amount;
  double? manualUnitPrice;

  CustomerLineRequest({
    this.productId,
    this.productPackId,
    this.offerId,
    this.quantity,
    this.amount,
    this.manualUnitPrice,
  });

  factory CustomerLineRequest.fromJson(Map<String, dynamic> json) =>
      _$CustomerLineRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CustomerLineRequestToJson(this);
}
