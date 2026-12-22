import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/data/models/name_model.dart';
import 'package:bakar_herbs/data/storage/local/app_prefs.dart';
import 'package:json_annotation/json_annotation.dart';

part 'privacy_policy_model.g.dart';

@JsonSerializable()
class PrivacyPolicyModel {
  Name? name;
  Name? desc;

  PrivacyPolicyModel({this.name, this.desc});

  String get localName =>
      getIt<AppPreferences>().lang == "en" ? name?.en ?? "" : name?.ar ?? "";

  String get localDesc =>
      getIt<AppPreferences>().lang == "en" ? desc?.en ?? "" : desc?.ar ?? "";

  factory PrivacyPolicyModel.fromJson(Map<String, dynamic> json) =>
      _$PrivacyPolicyModelFromJson(json);
  Map<String, dynamic> toJson() => _$PrivacyPolicyModelToJson(this);
}
