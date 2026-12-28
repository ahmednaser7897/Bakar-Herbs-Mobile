// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseModel _$ExpenseModelFromJson(Map<String, dynamic> json) => ExpenseModel(
  id: (json['id'] as num?)?.toInt(),
  expenseTypeId: (json['expenseTypeId'] as num?)?.toInt(),
  expenseTypeName: json['expenseTypeName'] as String?,
  amount: (json['amount'] as num?)?.toDouble(),
  expenseDate: json['expenseDate'] as String?,
  workerId: (json['workerId'] as num?)?.toInt(),
  workerName: json['workerName'] as String?,
  advanceDeducted: (json['advanceDeducted'] as num?)?.toDouble(),
  netPaid: (json['netPaid'] as num?)?.toDouble(),
  notes: json['notes'] as String?,
  createdByName: json['createdByName'] as String?,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$ExpenseModelToJson(ExpenseModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'expenseTypeId': ?instance.expenseTypeId,
      'expenseTypeName': ?instance.expenseTypeName,
      'amount': ?instance.amount,
      'expenseDate': ?instance.expenseDate,
      'workerId': ?instance.workerId,
      'workerName': ?instance.workerName,
      'advanceDeducted': ?instance.advanceDeducted,
      'netPaid': ?instance.netPaid,
      'notes': ?instance.notes,
      'createdByName': ?instance.createdByName,
      'createdAt': ?instance.createdAt,
    };

ExpenseRequest _$ExpenseRequestFromJson(Map<String, dynamic> json) =>
    ExpenseRequest(
      expenseTypeId: (json['expenseTypeId'] as num?)?.toInt(),
      amount: (json['amount'] as num?)?.toDouble(),
      expenseDate: json['expenseDate'] as String?,
      workerId: (json['workerId'] as num?)?.toInt(),
      advanceDeducted: (json['advanceDeducted'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$ExpenseRequestToJson(ExpenseRequest instance) =>
    <String, dynamic>{
      'expenseTypeId': ?instance.expenseTypeId,
      'amount': ?instance.amount,
      'expenseDate': ?instance.expenseDate,
      'workerId': ?instance.workerId,
      'advanceDeducted': ?instance.advanceDeducted,
      'notes': ?instance.notes,
    };
