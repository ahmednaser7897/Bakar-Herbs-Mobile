import 'package:json_annotation/json_annotation.dart';

part 'worker_model.g.dart';

@JsonSerializable()
class WorkerModel {
  int? id;
  String? name;
  double? salary;
  bool? isActive;
  double? advancesTotal;
  double? deductedTotal;
  double? advancesRemaining;

  WorkerModel({
    this.id,
    this.name,
    this.salary,
    this.isActive,
    this.advancesTotal,
    this.deductedTotal,
    this.advancesRemaining,
  });

  factory WorkerModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerModelFromJson(json);
  Map<String, dynamic> toJson() => _$WorkerModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class WorkerRequest {
  String? name;
  double? salary;
  bool? isActive;

  WorkerRequest({this.name, this.salary, this.isActive});

  factory WorkerRequest.fromJson(Map<String, dynamic> json) =>
      _$WorkerRequestFromJson(json);
  Map<String, dynamic> toJson() => _$WorkerRequestToJson(this);
}
