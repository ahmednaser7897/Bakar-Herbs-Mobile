import 'package:bakar_herbs/features/suppliers/data/enums/payment_method.dart';
import 'package:json_annotation/json_annotation.dart';

part 'supplier_payment_model.g.dart';

@JsonSerializable()
class SupplierPaymentModel {
  int? id;
  int? supplierId;
  String? supplierName;
  int? purchaseInvoiceId;
  String? purchaseInvoiceDate;
  double? amount;
  PaymentMethod? method;
  String? paidAt;
  String? details;
  String? createdByName;
  String? createdAt;

  SupplierPaymentModel({
    this.id,
    this.supplierId,
    this.supplierName,
    this.purchaseInvoiceId,
    this.purchaseInvoiceDate,
    this.amount,
    this.method,
    this.paidAt,
    this.details,
    this.createdByName,
    this.createdAt,
  });

  factory SupplierPaymentModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierPaymentModelFromJson(json);
  Map<String, dynamic> toJson() => _$SupplierPaymentModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class SupplierPaymentRequest {
  int? supplierId;
  int? purchaseInvoiceId;
  double? amount;
  PaymentMethod? method;
  String? paidAt;
  String? details;

  SupplierPaymentRequest({
    this.supplierId,
    this.purchaseInvoiceId,
    this.amount,
    this.method,
    this.paidAt,
    this.details,
  });

  factory SupplierPaymentRequest.fromJson(Map<String, dynamic> json) =>
      _$SupplierPaymentRequestFromJson(json);
  Map<String, dynamic> toJson() => _$SupplierPaymentRequestToJson(this);
}
