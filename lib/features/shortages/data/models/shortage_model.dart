import 'package:bakar_herbs/features/shortages/data/enums/shortage_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'shortage_model.g.dart';

@JsonSerializable()
class ShortageModel {
  int? id;
  ShortageType? type;
  int? productId;
  String? name;
  String? itemName;
  double? quantity;
  int? unitId;
  String? unitName;
  int? supplierId;
  String? supplierName;
  String? notes;
  int? resolvedByInvoiceId;
  String? resolvedAt;
  String? createdByName;
  String? createdAt;

  ShortageModel({
    this.id,
    this.type,
    this.productId,
    this.name,
    this.itemName,
    this.quantity,
    this.unitId,
    this.unitName,
    this.supplierId,
    this.supplierName,
    this.notes,
    this.resolvedByInvoiceId,
    this.resolvedAt,
    this.createdByName,
    this.createdAt,
  });

  factory ShortageModel.fromJson(Map<String, dynamic> json) =>
      _$ShortageModelFromJson(json);
  Map<String, dynamic> toJson() => _$ShortageModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class ShortageRequest {
  ShortageType? type;
  int? productId;
  String? itemName;
  double? quantity;
  int? unitId;
  int? supplierId;
  String? notes;

  ShortageRequest({
    this.type,
    this.productId,
    this.itemName,
    this.quantity,
    this.unitId,
    this.supplierId,
    this.notes,
  });

  factory ShortageRequest.fromJson(Map<String, dynamic> json) =>
      _$ShortageRequestFromJson(json);
  Map<String, dynamic> toJson() => _$ShortageRequestToJson(this);
}
