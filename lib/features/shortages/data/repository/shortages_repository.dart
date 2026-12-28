import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/shortages/data/models/shortage_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'shortages_repository.g.dart';

@RestApi()
abstract class ShortagesServiceClient {
  factory ShortagesServiceClient(Dio dio, {String baseUrl}) =
      _ShortagesServiceClient;

  @GET(ApiUrls.shortages)
  Future<BaseResponse<List<ShortageModel>>> getShortages(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.shortages}/{id}')
  Future<BaseResponse<ShortageModel>> getShortage(@Path() int id);

  @POST(ApiUrls.shortages)
  Future<BaseResponse<int>> addShortage(@Body() ShortageRequest body);

  @PUT('${ApiUrls.shortages}/{id}')
  Future<BaseResponse<bool>> updateShortage(
    @Path() int id,
    @Body() ShortageRequest body,
  );

  @DELETE('${ApiUrls.shortages}/{id}')
  Future<BaseResponse<bool>> deleteShortage(@Path() int id);

  @PUT('${ApiUrls.shortages}/{id}/resolved')
  Future<BaseResponse<bool>> setShortageResolved(
    @Path() int id,
    @Query('value') bool value,
  );
}

@injectable
class ShortagesRepository {
  final ShortagesServiceClient _client;
  final SafeApi _safeApi;
  ShortagesRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<ShortageModel>>>> getShortages(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getShortages(query));
  }

  Future<Either<Failure, BaseResponse<ShortageModel>>> getShortage(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.getShortage(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addShortage(
    ShortageRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addShortage(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateShortage(
    int id,
    ShortageRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateShortage(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteShortage(int id) async {
    return await _safeApi.call(apiCall: _client.deleteShortage(id));
  }

  Future<Either<Failure, BaseResponse<bool>>> setShortageResolved(
    int id,
    bool value,
  ) async {
    return await _safeApi.call(apiCall: _client.setShortageResolved(id, value));
  }
}
