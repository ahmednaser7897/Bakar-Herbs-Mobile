// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worker_advance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkerAdvanceModel _$WorkerAdvanceModelFromJson(Map<String, dynamic> json) =>
    WorkerAdvanceModel(
      id: (json['id'] as num?)?.toInt(),
      workerId: (json['workerId'] as num?)?.toInt(),
      workerName: json['workerName'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      advanceDate: json['advanceDate'] as String?,
      notes: json['notes'] as String?,
      createdByName: json['createdByName'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$WorkerAdvanceModelToJson(WorkerAdvanceModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'workerId': ?instance.workerId,
      'workerName': ?instance.workerName,
      'amount': ?instance.amount,
      'advanceDate': ?instance.advanceDate,
      'notes': ?instance.notes,
      'createdByName': ?instance.createdByName,
      'createdAt': ?instance.createdAt,
    };

WorkerAdvanceRequest _$WorkerAdvanceRequestFromJson(
  Map<String, dynamic> json,
) => WorkerAdvanceRequest(
  workerId: (json['workerId'] as num?)?.toInt(),
  amount: (json['amount'] as num?)?.toDouble(),
  advanceDate: json['advanceDate'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$WorkerAdvanceRequestToJson(
  WorkerAdvanceRequest instance,
) => <String, dynamic>{
  'workerId': ?instance.workerId,
  'amount': ?instance.amount,
  'advanceDate': ?instance.advanceDate,
  'notes': ?instance.notes,
};
