import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/auth/data/model/user_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_repository.g.dart';

@RestApi()
abstract class AuthServiceClient {
  factory AuthServiceClient(Dio dio, {String baseUrl}) = _AuthServiceClient;

  @POST(ApiUrls.login)
  Future<BaseResponse<LoginModel>> login(@Body() Map<String, dynamic> body);

  @POST(ApiUrls.logout)
  Future<BaseResponse<bool>> logout(@Body() Map<String, dynamic> body);

  @POST(ApiUrls.forgotPassword)
  Future<BaseResponse<bool>> forgotPassword(@Body() Map<String, dynamic> body);

  @POST(ApiUrls.verifyOtp)
  Future<BaseResponse<bool>> verifyOtp(@Body() Map<String, dynamic> body);

  @POST(ApiUrls.resetPassword)
  Future<BaseResponse<bool>> resetPassword(@Body() Map<String, dynamic> body);

  @POST(ApiUrls.changePassword)
  Future<BaseResponse<LoginModel>> changePassword(
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiUrls.me)
  Future<BaseResponse<UserModel>> getMe();

  @PUT(ApiUrls.me)
  Future<BaseResponse<bool>> updateMe(@Body() UpdateUserRequest body);
}

@injectable
class AuthRepository {
  final AuthServiceClient _client;
  final SafeApi _safeApi;
  AuthRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<LoginModel>>> login(
    Map<String, dynamic> body,
  ) async {
    return await _safeApi.call(apiCall: _client.login(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> logout(
    Map<String, dynamic> body,
  ) async {
    return await _safeApi.call(apiCall: _client.logout(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> forgotPassword(
    Map<String, dynamic> body,
  ) async {
    return await _safeApi.call(apiCall: _client.forgotPassword(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> verifyOtp(
    Map<String, dynamic> body,
  ) async {
    return await _safeApi.call(apiCall: _client.verifyOtp(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> resetPassword(
    Map<String, dynamic> body,
  ) async {
    return await _safeApi.call(apiCall: _client.resetPassword(body));
  }

  Future<Either<Failure, BaseResponse<LoginModel>>> changePassword(
    Map<String, dynamic> body,
  ) async {
    return await _safeApi.call(apiCall: _client.changePassword(body));
  }

  Future<Either<Failure, BaseResponse<UserModel>>> getMe() async {
    return await _safeApi.call(apiCall: _client.getMe());
  }

  Future<Either<Failure, BaseResponse<bool>>> updateMe(
    UpdateUserRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateMe(body));
  }
}
