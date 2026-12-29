import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:bakar_herbs/features/addresses/data/models/address_model.dart';

part 'addresses_repository.g.dart';

@RestApi()
abstract class AddressesServiceClient {
  factory AddressesServiceClient(Dio dio) = _AddressesServiceClient;

  @GET(ApiUrls.addresses)
  Future<BaseResponse<List<AddressModel>>> getAddresses();

  @POST(ApiUrls.addresses)
  Future<BaseResponse<int>> addAddress(@Body() AddressRequest body);

  @PUT('${ApiUrls.addresses}/{id}')
  Future<BaseResponse<bool>> updateAddress(
    @Path('id') int id,
    @Body() AddressRequest body,
  );

  @DELETE('${ApiUrls.addresses}/{id}')
  Future<BaseResponse<bool>> deleteAddress(@Path('id') int id);
}

@injectable
class AddressesRepository {
  final AddressesServiceClient _client;
  final SafeApi _safeApi;
  AddressesRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<AddressModel>>>>
  getAddresses() async {
    return await _safeApi.call(apiCall: _client.getAddresses());
  }

  Future<Either<Failure, BaseResponse<int>>> addAddress(
    AddressRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addAddress(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateAddress(
    int id,
    AddressRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateAddress(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteAddress(int id) async {
    return await _safeApi.call(apiCall: _client.deleteAddress(id));
  }
}
