import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_model.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_payment_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'suppliers_repository.g.dart';

@RestApi()
abstract class SuppliersServiceClient {
  factory SuppliersServiceClient(Dio dio, {String baseUrl}) =
      _SuppliersServiceClient;

  @GET(ApiUrls.suppliers)
  Future<BaseResponse<List<SupplierModel>>> getSuppliers(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.suppliers}/{id}')
  Future<BaseResponse<SupplierModel>> getSupplier(@Path() int id);

  @POST(ApiUrls.suppliers)
  Future<BaseResponse<int>> addSupplier(@Body() SupplierRequest body);

  @PUT('${ApiUrls.suppliers}/{id}')
  Future<BaseResponse<bool>> updateSupplier(
    @Path() int id,
    @Body() SupplierRequest body,
  );

  @DELETE('${ApiUrls.suppliers}/{id}')
  Future<BaseResponse<bool>> deleteSupplier(@Path() int id);

  @GET(ApiUrls.supplierPayments)
  Future<BaseResponse<List<SupplierPaymentModel>>> getPayments(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.supplierPayments}/{id}')
  Future<BaseResponse<SupplierPaymentModel>> getPayment(@Path() int id);

  @POST(ApiUrls.supplierPayments)
  Future<BaseResponse<int>> addPayment(@Body() SupplierPaymentRequest body);

  @PUT('${ApiUrls.supplierPayments}/{id}')
  Future<BaseResponse<bool>> updatePayment(
    @Path() int id,
    @Body() SupplierPaymentRequest body,
  );

  @DELETE('${ApiUrls.supplierPayments}/{id}')
  Future<BaseResponse<bool>> deletePayment(@Path() int id);
}

@injectable
class SuppliersRepository {
  final SuppliersServiceClient _client;
  final SafeApi _safeApi;
  SuppliersRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<SupplierModel>>>> getSuppliers(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getSuppliers(query));
  }

  Future<Either<Failure, BaseResponse<SupplierModel>>> getSupplier(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.getSupplier(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addSupplier(
    SupplierRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addSupplier(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateSupplier(
    int id,
    SupplierRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateSupplier(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteSupplier(int id) async {
    return await _safeApi.call(apiCall: _client.deleteSupplier(id));
  }

  Future<Either<Failure, BaseResponse<List<SupplierPaymentModel>>>> getPayments(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getPayments(query));
  }

  Future<Either<Failure, BaseResponse<SupplierPaymentModel>>> getPayment(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.getPayment(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addPayment(
    SupplierPaymentRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addPayment(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updatePayment(
    int id,
    SupplierPaymentRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updatePayment(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deletePayment(int id) async {
    return await _safeApi.call(apiCall: _client.deletePayment(id));
  }
}
