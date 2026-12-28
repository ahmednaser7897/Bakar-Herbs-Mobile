import 'package:json_annotation/json_annotation.dart';

part 'owner_withdrawal_model.g.dart';

@JsonSerializable()
class OwnerWithdrawalModel {
  int? id;
  double? amount;
  String? withdrawalDate;
  String? notes;
  String? createdByName;
  String? createdAt;

  OwnerWithdrawalModel({
    this.id,
    this.amount,
    this.withdrawalDate,
    this.notes,
    this.createdByName,
    this.createdAt,
  });

  factory OwnerWithdrawalModel.fromJson(Map<String, dynamic> json) =>
      _$OwnerWithdrawalModelFromJson(json);
  Map<String, dynamic> toJson() => _$OwnerWithdrawalModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class OwnerWithdrawalRequest {
  double? amount;
  String? withdrawalDate;
  String? notes;

  OwnerWithdrawalRequest({this.amount, this.withdrawalDate, this.notes});

  factory OwnerWithdrawalRequest.fromJson(Map<String, dynamic> json) =>
      _$OwnerWithdrawalRequestFromJson(json);
  Map<String, dynamic> toJson() => _$OwnerWithdrawalRequestToJson(this);
}
