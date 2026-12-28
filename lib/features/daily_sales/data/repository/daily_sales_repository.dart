import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/daily_sales/data/models/daily_sale_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'daily_sales_repository.g.dart';

@RestApi()
abstract class DailySalesServiceClient {
  factory DailySalesServiceClient(Dio dio, {String baseUrl}) =
      _DailySalesServiceClient;

  @GET(ApiUrls.dailySales)
  Future<BaseResponse<List<DailySaleModel>>> getDailySales(
    @Queries() Map<String, dynamic> query,
  );

  @POST(ApiUrls.dailySales)
  Future<BaseResponse<int>> addDailySale(@Body() DailySaleRequest body);

  @DELETE('${ApiUrls.dailySales}/{id}')
  Future<BaseResponse<bool>> deleteDailySale(@Path() int id);
}

@injectable
class DailySalesRepository {
  final DailySalesServiceClient _client;
  final SafeApi _safeApi;
  DailySalesRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<DailySaleModel>>>> getDailySales(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getDailySales(query));
  }

  Future<Either<Failure, BaseResponse<int>>> addDailySale(
    DailySaleRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addDailySale(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteDailySale(int id) async {
    return await _safeApi.call(apiCall: _client.deleteDailySale(id));
  }
}
