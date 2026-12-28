import 'package:json_annotation/json_annotation.dart';

part 'supplier_model.g.dart';

@JsonSerializable()
class SupplierModel {
  int? id;
  String? name;
  String? phone;
  String? notes;
  double? invoicesTotal;
  double? paidTotal;
  double? returnsTotal;
  double? refundsTotal;
  double? remaining;

  SupplierModel({
    this.id,
    this.name,
    this.phone,
    this.notes,
    this.invoicesTotal,
    this.paidTotal,
    this.returnsTotal,
    this.refundsTotal,
    this.remaining,
  });

  factory SupplierModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierModelFromJson(json);
  Map<String, dynamic> toJson() => _$SupplierModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class SupplierRequest {
  String? name;
  String? phone;
  String? notes;

  SupplierRequest({this.name, this.phone, this.notes});

  factory SupplierRequest.fromJson(Map<String, dynamic> json) =>
      _$SupplierRequestFromJson(json);
  Map<String, dynamic> toJson() => _$SupplierRequestToJson(this);
}
