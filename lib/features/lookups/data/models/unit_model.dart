import 'package:bakar_herbs/features/lookups/data/enums/unit_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'unit_model.g.dart';

@JsonSerializable()
class UnitModel {
  int? id;
  String? name;
  String? nameAr;
  String? nameEn;
  UnitType? type;

  UnitModel({this.id, this.name, this.nameAr, this.nameEn, this.type});

  factory UnitModel.fromJson(Map<String, dynamic> json) =>
      _$UnitModelFromJson(json);
  Map<String, dynamic> toJson() => _$UnitModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class UnitRequest {
  String? nameAr;
  String? nameEn;
  UnitType? type;

  UnitRequest({this.nameAr, this.nameEn, this.type});

  factory UnitRequest.fromJson(Map<String, dynamic> json) =>
      _$UnitRequestFromJson(json);
  Map<String, dynamic> toJson() => _$UnitRequestToJson(this);
}
