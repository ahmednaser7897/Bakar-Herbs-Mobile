import 'package:json_annotation/json_annotation.dart';

part 'brand_model.g.dart';

@JsonSerializable()
class BrandModel {
  int? id;
  String? name;
  String? nameAr;
  String? nameEn;
  String? description;
  String? imageUrl;

  BrandModel({
    this.id,
    this.name,
    this.nameAr,
    this.nameEn,
    this.description,
    this.imageUrl,
  });

  factory BrandModel.fromJson(Map<String, dynamic> json) =>
      _$BrandModelFromJson(json);
  Map<String, dynamic> toJson() => _$BrandModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class BrandRequest {
  String? nameAr;
  String? nameEn;
  String? description;
  String? imageUrl;

  BrandRequest({this.nameAr, this.nameEn, this.description, this.imageUrl});

  factory BrandRequest.fromJson(Map<String, dynamic> json) =>
      _$BrandRequestFromJson(json);
  Map<String, dynamic> toJson() => _$BrandRequestToJson(this);
}
