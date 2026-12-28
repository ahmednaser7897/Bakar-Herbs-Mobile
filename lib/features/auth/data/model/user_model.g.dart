// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginModel _$LoginModelFromJson(Map<String, dynamic> json) => LoginModel(
  user: json['user'] == null
      ? null
      : UserModel.fromJson(json['user'] as Map<String, dynamic>),
  tokenResponse: json['tokenResponse'] == null
      ? null
      : TokenModel.fromJson(json['tokenResponse'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LoginModelToJson(LoginModel instance) =>
    <String, dynamic>{
      'user': ?instance.user?.toJson(),
      'tokenResponse': ?instance.tokenResponse?.toJson(),
    };

TokenModel _$TokenModelFromJson(Map<String, dynamic> json) => TokenModel(
  token: json['token'] as String?,
  refreshToken: json['refreshToken'] as String?,
  refreshTokenExpiresOn: json['refreshTokenExpiresOn'] as String?,
);

Map<String, dynamic> _$TokenModelToJson(TokenModel instance) =>
    <String, dynamic>{
      'token': ?instance.token,
      'refreshToken': ?instance.refreshToken,
      'refreshTokenExpiresOn': ?instance.refreshTokenExpiresOn,
    };

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String?,
  name: json['name'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  imageUrl: json['imageUrl'] as String?,
  isActive: json['isActive'] as bool?,
  roles: (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': ?instance.id,
  'name': ?instance.name,
  'phoneNumber': ?instance.phoneNumber,
  'imageUrl': ?instance.imageUrl,
  'isActive': ?instance.isActive,
  'roles': ?instance.roles,
};

UpdateUserRequest _$UpdateUserRequestFromJson(Map<String, dynamic> json) =>
    UpdateUserRequest(
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$UpdateUserRequestToJson(UpdateUserRequest instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'phone': ?instance.phone,
      'imageUrl': ?instance.imageUrl,
    };

UserRequest _$UserRequestFromJson(Map<String, dynamic> json) => UserRequest(
  name: json['name'] as String?,
  phone: json['phone'] as String?,
  password: json['password'] as String?,
);

Map<String, dynamic> _$UserRequestToJson(UserRequest instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'phone': ?instance.phone,
      'password': ?instance.password,
    };
