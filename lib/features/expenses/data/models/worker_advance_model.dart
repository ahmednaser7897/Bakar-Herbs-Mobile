import 'package:json_annotation/json_annotation.dart';

part 'worker_advance_model.g.dart';

@JsonSerializable()
class WorkerAdvanceModel {
  int? id;
  int? workerId;
  String? workerName;
  double? amount;
  String? advanceDate;
  String? notes;
  String? createdByName;
  String? createdAt;

  WorkerAdvanceModel({
    this.id,
    this.workerId,
    this.workerName,
    this.amount,
    this.advanceDate,
    this.notes,
    this.createdByName,
    this.createdAt,
  });

  factory WorkerAdvanceModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerAdvanceModelFromJson(json);
  Map<String, dynamic> toJson() => _$WorkerAdvanceModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class WorkerAdvanceRequest {
  int? workerId;
  double? amount;
  String? advanceDate;
  String? notes;

  WorkerAdvanceRequest({
    this.workerId,
    this.amount,
    this.advanceDate,
    this.notes,
  });

  factory WorkerAdvanceRequest.fromJson(Map<String, dynamic> json) =>
      _$WorkerAdvanceRequestFromJson(json);
  Map<String, dynamic> toJson() => _$WorkerAdvanceRequestToJson(this);
}
