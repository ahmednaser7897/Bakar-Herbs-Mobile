import 'package:json_annotation/json_annotation.dart';

part 'address_model.g.dart';

@JsonSerializable()
class AddressModel {
  int? id;
  String? label;
  String? country;
  String? city;
  String? area;
  String? description;
  double? latitude;
  double? longitude;
  String? phone;
  bool? isDefault;

  AddressModel({
    this.id,
    this.label,
    this.country,
    this.city,
    this.area,
    this.description,
    this.latitude,
    this.longitude,
    this.phone,
    this.isDefault,
  });

  // "Cairo, Nasr City, building 5"
  String get text => [
    country,
    city,
    area,
    description,
  ].where((x) => (x ?? '').isNotEmpty).join('، ');

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);
  Map<String, dynamic> toJson() => _$AddressModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class AddressRequest {
  String? label;
  String? country;
  String? city;
  String? area;
  String? description;
  double? latitude;
  double? longitude;
  String? phone;
  bool? isDefault;

  AddressRequest({
    this.label,
    this.country,
    this.city,
    this.area,
    this.description,
    this.latitude,
    this.longitude,
    this.phone,
    this.isDefault,
  });

  factory AddressRequest.fromJson(Map<String, dynamic> json) =>
      _$AddressRequestFromJson(json);
  Map<String, dynamic> toJson() => _$AddressRequestToJson(this);
}
