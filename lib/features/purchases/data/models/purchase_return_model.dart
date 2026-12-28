import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:bakar_herbs/features/suppliers/data/enums/payment_method.dart';
import 'package:json_annotation/json_annotation.dart';

part 'purchase_return_model.g.dart';

@JsonSerializable()
class PurchaseReturnModel {
  int? id;
  int? supplierId;
  String? supplierName;
  int? purchaseInvoiceId;
  String? purchaseInvoiceDate;
  String? returnDate;
  double? total;
  double? refundAmount;
  PaymentMethod? refundMethod;
  String? notes;
  List<PurchaseLineModel>? items;
  String? createdByName;
  String? createdAt;

  PurchaseReturnModel({
    this.id,
    this.supplierId,
    this.supplierName,
    this.purchaseInvoiceId,
    this.purchaseInvoiceDate,
    this.returnDate,
    this.total,
    this.refundAmount,
    this.refundMethod,
    this.notes,
    this.items,
    this.createdByName,
    this.createdAt,
  });

  factory PurchaseReturnModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseReturnModelFromJson(json);
  Map<String, dynamic> toJson() => _$PurchaseReturnModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class PurchaseReturnRequest {
  int? supplierId;
  int? purchaseInvoiceId;
  String? returnDate;
  double? refundAmount;
  PaymentMethod? refundMethod;
  String? notes;
  List<PurchaseLineRequest>? items;

  PurchaseReturnRequest({
    this.supplierId,
    this.purchaseInvoiceId,
    this.returnDate,
    this.refundAmount,
    this.refundMethod,
    this.notes,
    this.items,
  });

  factory PurchaseReturnRequest.fromJson(Map<String, dynamic> json) =>
      _$PurchaseReturnRequestFromJson(json);
  Map<String, dynamic> toJson() => _$PurchaseReturnRequestToJson(this);
}
