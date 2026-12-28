import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/offers/data/models/offer_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'offers_repository.g.dart';

@RestApi()
abstract class OffersServiceClient {
  factory OffersServiceClient(Dio dio, {String baseUrl}) = _OffersServiceClient;

  @GET(ApiUrls.offers)
  Future<BaseResponse<List<OfferModel>>> getOffers(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.offers}/{id}')
  Future<BaseResponse<OfferModel>> getOffer(@Path() int id);

  @POST(ApiUrls.offers)
  Future<BaseResponse<int>> addOffer(@Body() OfferRequest body);

  @PUT('${ApiUrls.offers}/{id}')
  Future<BaseResponse<bool>> updateOffer(
    @Path() int id,
    @Body() OfferRequest body,
  );

  @DELETE('${ApiUrls.offers}/{id}')
  Future<BaseResponse<bool>> deleteOffer(@Path() int id);

  @PUT('${ApiUrls.offers}/{id}/active')
  Future<BaseResponse<bool>> setOfferActive(
    @Path() int id,
    @Query('value') bool value,
  );
}

@injectable
class OffersRepository {
  final OffersServiceClient _client;
  final SafeApi _safeApi;
  OffersRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<OfferModel>>>> getOffers(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getOffers(query));
  }

  Future<Either<Failure, BaseResponse<OfferModel>>> getOffer(int id) async {
    return await _safeApi.call(apiCall: _client.getOffer(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addOffer(OfferRequest body) async {
    return await _safeApi.call(apiCall: _client.addOffer(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateOffer(
    int id,
    OfferRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateOffer(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteOffer(int id) async {
    return await _safeApi.call(apiCall: _client.deleteOffer(id));
  }

  Future<Either<Failure, BaseResponse<bool>>> setOfferActive(
    int id,
    bool value,
  ) async {
    return await _safeApi.call(apiCall: _client.setOfferActive(id, value));
  }
}
