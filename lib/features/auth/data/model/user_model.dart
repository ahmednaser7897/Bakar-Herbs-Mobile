import 'package:json_annotation/json_annotation.dart';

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
  String? imageUrl;
  bool? isActive;
  List<String>? roles;

  UserModel({
    this.id,
    this.name,
    this.phoneNumber,
    this.imageUrl,
    this.isActive,
    this.roles,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

@JsonSerializable(includeIfNull: false)
class UpdateUserRequest {
  String? name;
  String? phone;
  String? imageUrl;

  UpdateUserRequest({this.name, this.phone, this.imageUrl});

  factory UpdateUserRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateUserRequestFromJson(json);
  Map<String, dynamic> toJson() => _$UpdateUserRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class UserRequest {
  String? name;
  String? phone;
  String? password;

  UserRequest({this.name, this.phone, this.password});

  factory UserRequest.fromJson(Map<String, dynamic> json) =>
      _$UserRequestFromJson(json);
  Map<String, dynamic> toJson() => _$UserRequestToJson(this);
}
