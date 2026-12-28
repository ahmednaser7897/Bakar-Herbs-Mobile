import 'package:json_annotation/json_annotation.dart';

part 'expense_type_model.g.dart';

@JsonSerializable()
class ExpenseTypeModel {
  int? id;
  String? name;
  String? nameAr;
  String? nameEn;

  ExpenseTypeModel({this.id, this.name, this.nameAr, this.nameEn});

  factory ExpenseTypeModel.fromJson(Map<String, dynamic> json) =>
      _$ExpenseTypeModelFromJson(json);
  Map<String, dynamic> toJson() => _$ExpenseTypeModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class ExpenseTypeRequest {
  String? nameAr;
  String? nameEn;

  ExpenseTypeRequest({this.nameAr, this.nameEn});

  factory ExpenseTypeRequest.fromJson(Map<String, dynamic> json) =>
      _$ExpenseTypeRequestFromJson(json);
  Map<String, dynamic> toJson() => _$ExpenseTypeRequestToJson(this);
}
