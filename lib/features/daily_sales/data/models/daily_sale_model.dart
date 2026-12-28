import 'package:json_annotation/json_annotation.dart';

part 'daily_sale_model.g.dart';

@JsonSerializable()
class DailySaleModel {
  int? id;
  String? saleDate;
  double? cashAmount;
  double? walletAmount;
  double? instapayAmount;
  double? total;
  String? notes;
  String? createdByName;
  String? createdAt;

  DailySaleModel({
    this.id,
    this.saleDate,
    this.cashAmount,
    this.walletAmount,
    this.instapayAmount,
    this.total,
    this.notes,
    this.createdByName,
    this.createdAt,
  });

  factory DailySaleModel.fromJson(Map<String, dynamic> json) =>
      _$DailySaleModelFromJson(json);
  Map<String, dynamic> toJson() => _$DailySaleModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class DailySaleRequest {
  String? saleDate;
  double? cashAmount;
  double? walletAmount;
  double? instapayAmount;
  String? notes;

  DailySaleRequest({
    this.saleDate,
    this.cashAmount,
    this.walletAmount,
    this.instapayAmount,
    this.notes,
  });

  factory DailySaleRequest.fromJson(Map<String, dynamic> json) =>
      _$DailySaleRequestFromJson(json);
  Map<String, dynamic> toJson() => _$DailySaleRequestToJson(this);
}
