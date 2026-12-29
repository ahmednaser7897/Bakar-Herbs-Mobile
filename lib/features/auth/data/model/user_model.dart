import 'package:json_annotation/json_annotation.dart';
import 'package:bakar_herbs/features/auth/data/enums/gender.dart';

part 'user_model.g.dart';

@JsonSerializable()
class LoginModel {
  UserModel? user;
  TokenModel? tokenResponse;

  LoginModel({this.user, this.tokenResponse});

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);
  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}

@JsonSerializable()
class TokenModel {
  String? token;
  String? refreshToken;
  String? refreshTokenExpiresOn;

  TokenModel({this.token, this.refreshToken, this.refreshTokenExpiresOn});

  factory TokenModel.fromJson(Map<String, dynamic> json) =>
      _$TokenModelFromJson(json);
  Map<String, dynamic> toJson() => _$TokenModelToJson(this);
}

@JsonSerializable()
class UserModel {
  String? id;
  String? name;
  String? phoneNumber;
  String? email;
  String? imageUrl;
  Gender? gender;
  String? birthDate;
  // Counted by the server from the birth date
  int? age;
  String? bio;
  String? lastLoginAt;
  bool? isActive;
  List<String>? roles;

  UserModel({
    this.id,
    this.name,
    this.phoneNumber,
    this.email,
    this.imageUrl,
    this.gender,
    this.birthDate,
    this.age,
    this.bio,
    this.lastLoginAt,
    this.isActive,
    this.roles,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

// Adds a user, or saves my account (which has no password)
@JsonSerializable(includeIfNull: false)
class UserRequest {
  String? name;
  String? phone;
  String? password;
  String? email;
  String? imageUrl;
  Gender? gender;
  String? birthDate;
  String? bio;

  UserRequest({
    this.name,
    this.phone,
    this.password,
    this.email,
    this.imageUrl,
    this.gender,
    this.birthDate,
    this.bio,
  });

  factory UserRequest.fromJson(Map<String, dynamic> json) =>
      _$UserRequestFromJson(json);
  Map<String, dynamic> toJson() => _$UserRequestToJson(this);
}
