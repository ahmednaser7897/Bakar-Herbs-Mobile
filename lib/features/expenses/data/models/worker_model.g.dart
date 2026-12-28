// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worker_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkerModel _$WorkerModelFromJson(Map<String, dynamic> json) => WorkerModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  salary: (json['salary'] as num?)?.toDouble(),
  isActive: json['isActive'] as bool?,
  advancesTotal: (json['advancesTotal'] as num?)?.toDouble(),
  deductedTotal: (json['deductedTotal'] as num?)?.toDouble(),
  advancesRemaining: (json['advancesRemaining'] as num?)?.toDouble(),
);

Map<String, dynamic> _$WorkerModelToJson(WorkerModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'salary': ?instance.salary,
      'isActive': ?instance.isActive,
      'advancesTotal': ?instance.advancesTotal,
      'deductedTotal': ?instance.deductedTotal,
      'advancesRemaining': ?instance.advancesRemaining,
    };

WorkerRequest _$WorkerRequestFromJson(Map<String, dynamic> json) =>
    WorkerRequest(
      name: json['name'] as String?,
      salary: (json['salary'] as num?)?.toDouble(),
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$WorkerRequestToJson(WorkerRequest instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'salary': ?instance.salary,
      'isActive': ?instance.isActive,
    };
