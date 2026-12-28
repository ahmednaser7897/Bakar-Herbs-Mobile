import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'products_repository.g.dart';

@RestApi()
abstract class ProductsServiceClient {
  factory ProductsServiceClient(Dio dio, {String baseUrl}) =
      _ProductsServiceClient;

  @GET(ApiUrls.products)
  Future<BaseResponse<List<ProductModel>>> getProducts(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.products}/{id}')
  Future<BaseResponse<ProductModel>> getProduct(@Path() int id);

  @POST(ApiUrls.products)
  Future<BaseResponse<int>> addProduct(@Body() ProductRequest body);

  @PUT('${ApiUrls.products}/{id}')
  Future<BaseResponse<bool>> updateProduct(
    @Path() int id,
    @Body() ProductRequest body,
  );

  @DELETE('${ApiUrls.products}/{id}')
  Future<BaseResponse<bool>> deleteProduct(@Path() int id);

  @GET('${ApiUrls.products}/{id}/priceHistory')
  Future<BaseResponse<List<LastPurchaseModel>>> getPriceHistory(@Path() int id);

  @PUT('${ApiUrls.products}/{id}/active')
  Future<BaseResponse<bool>> setProductActive(
    @Path() int id,
    @Query('value') bool value,
  );

  @PUT('${ApiUrls.products}/{id}/priceReviewed')
  Future<BaseResponse<bool>> setPriceReviewed(@Path() int id);
}

@injectable
class ProductsRepository {
  final ProductsServiceClient _client;
  final SafeApi _safeApi;
  ProductsRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<ProductModel>>>> getProducts(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getProducts(query));
  }

  Future<Either<Failure, BaseResponse<ProductModel>>> getProduct(int id) async {
    return await _safeApi.call(apiCall: _client.getProduct(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addProduct(
    ProductRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addProduct(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateProduct(
    int id,
    ProductRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateProduct(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteProduct(int id) async {
    return await _safeApi.call(apiCall: _client.deleteProduct(id));
  }

  Future<Either<Failure, BaseResponse<List<LastPurchaseModel>>>>
  getPriceHistory(int id) async {
    return await _safeApi.call(apiCall: _client.getPriceHistory(id));
  }

  Future<Either<Failure, BaseResponse<bool>>> setProductActive(
    int id,
    bool value,
  ) async {
    return await _safeApi.call(apiCall: _client.setProductActive(id, value));
  }

  Future<Either<Failure, BaseResponse<bool>>> setPriceReviewed(int id) async {
    return await _safeApi.call(apiCall: _client.setPriceReviewed(id));
  }
}
