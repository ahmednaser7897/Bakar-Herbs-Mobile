import 'package:json_annotation/json_annotation.dart';

part 'expense_model.g.dart';

@JsonSerializable()
class ExpenseModel {
  int? id;
  int? expenseTypeId;
  String? expenseTypeName;
  double? amount;
  String? expenseDate;
  int? workerId;
  String? workerName;
  double? advanceDeducted;
  double? netPaid;
  String? notes;
  String? createdByName;
  String? createdAt;

  ExpenseModel({
    this.id,
    this.expenseTypeId,
    this.expenseTypeName,
    this.amount,
    this.expenseDate,
    this.workerId,
    this.workerName,
    this.advanceDeducted,
    this.netPaid,
    this.notes,
    this.createdByName,
    this.createdAt,
  });

  factory ExpenseModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseModelFromJson(json);
  Map<String, dynamic> toJson() => _$ExpenseModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class ExpenseRequest {
  int? expenseTypeId;
  double? amount;
  String? expenseDate;
  int? workerId;
  double? advanceDeducted;
  String? notes;

  ExpenseRequest({
    this.expenseTypeId,
    this.amount,
    this.expenseDate,
    this.workerId,
    this.advanceDeducted,
    this.notes,
  });

  factory ExpenseRequest.fromJson(Map<String, dynamic> json) =>
      _$ExpenseRequestFromJson(json);
  Map<String, dynamic> toJson() => _$ExpenseRequestToJson(this);
}
