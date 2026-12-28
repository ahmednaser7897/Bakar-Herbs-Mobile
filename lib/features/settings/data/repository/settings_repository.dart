import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/auth/data/model/user_model.dart';
import 'package:bakar_herbs/features/settings/data/models/shop_setting_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'settings_repository.g.dart';

@RestApi()
abstract class SettingsServiceClient {
  factory SettingsServiceClient(Dio dio, {String baseUrl}) =
      _SettingsServiceClient;

  @GET(ApiUrls.shopSetting)
  Future<BaseResponse<ShopSettingModel>> getShopSetting();

  @PUT(ApiUrls.shopSetting)
  Future<BaseResponse<bool>> updateShopSetting(@Body() ShopSettingModel body);

  @GET(ApiUrls.users)
  Future<BaseResponse<List<UserModel>>> getUsers();

  @POST(ApiUrls.users)
  Future<BaseResponse<String>> addUser(@Body() UserRequest body);

  @PUT('${ApiUrls.users}/{id}/active')
  Future<BaseResponse<bool>> setUserActive(
    @Path() String id,
    @Query('value') bool value,
  );
}

@injectable
class SettingsRepository {
  final SettingsServiceClient _client;
  final SafeApi _safeApi;
  SettingsRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<ShopSettingModel>>>
  getShopSetting() async {
    return await _safeApi.call(apiCall: _client.getShopSetting());
  }

  Future<Either<Failure, BaseResponse<bool>>> updateShopSetting(
    ShopSettingModel body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateShopSetting(body));
  }

  Future<Either<Failure, BaseResponse<List<UserModel>>>> getUsers() async {
    return await _safeApi.call(apiCall: _client.getUsers());
  }

  Future<Either<Failure, BaseResponse<String>>> addUser(
    UserRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addUser(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> setUserActive(
    String id,
    bool value,
  ) async {
    return await _safeApi.call(apiCall: _client.setUserActive(id, value));
  }
}
