import 'package:json_annotation/json_annotation.dart';

part 'category_model.g.dart';

@JsonSerializable()
class CategoryModel {
  int? id;
  String? name;
  String? nameAr;
  String? nameEn;
  String? description;
  String? imageUrl;

  CategoryModel({
    this.id,
    this.name,
    this.nameAr,
    this.nameEn,
    this.description,
    this.imageUrl,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class CategoryRequest {
  String? nameAr;
  String? nameEn;
  String? description;
  String? imageUrl;

  CategoryRequest({this.nameAr, this.nameEn, this.description, this.imageUrl});

  factory CategoryRequest.fromJson(Map<String, dynamic> json) =>
      _$CategoryRequestFromJson(json);
  Map<String, dynamic> toJson() => _$CategoryRequestToJson(this);
}
