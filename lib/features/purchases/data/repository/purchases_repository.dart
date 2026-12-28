import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_return_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'purchases_repository.g.dart';

@RestApi()
abstract class PurchasesServiceClient {
  factory PurchasesServiceClient(Dio dio, {String baseUrl}) =
      _PurchasesServiceClient;

  @GET(ApiUrls.purchaseInvoices)
  Future<BaseResponse<List<PurchaseInvoiceModel>>> getPurchaseInvoices(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.purchaseInvoices}/{id}')
  Future<BaseResponse<PurchaseInvoiceModel>> getPurchaseInvoice(@Path() int id);

  @POST(ApiUrls.purchaseInvoices)
  Future<BaseResponse<SavePurchaseResultModel>> addPurchaseInvoice(
    @Body() PurchaseInvoiceRequest body,
  );

  @PUT('${ApiUrls.purchaseInvoices}/{id}')
  Future<BaseResponse<SavePurchaseResultModel>> updatePurchaseInvoice(
    @Path() int id,
    @Body() PurchaseInvoiceRequest body,
  );

  @DELETE('${ApiUrls.purchaseInvoices}/{id}')
  Future<BaseResponse<bool>> deletePurchaseInvoice(@Path() int id);

  @GET(ApiUrls.purchaseReturns)
  Future<BaseResponse<List<PurchaseReturnModel>>> getPurchaseReturns(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.purchaseReturns}/{id}')
  Future<BaseResponse<PurchaseReturnModel>> getPurchaseReturn(@Path() int id);

  @POST(ApiUrls.purchaseReturns)
  Future<BaseResponse<int>> addPurchaseReturn(
    @Body() PurchaseReturnRequest body,
  );

  @PUT('${ApiUrls.purchaseReturns}/{id}')
  Future<BaseResponse<bool>> updatePurchaseReturn(
    @Path() int id,
    @Body() PurchaseReturnRequest body,
  );

  @DELETE('${ApiUrls.purchaseReturns}/{id}')
  Future<BaseResponse<bool>> deletePurchaseReturn(@Path() int id);
}

@injectable
class PurchasesRepository {
  final PurchasesServiceClient _client;
  final SafeApi _safeApi;
  PurchasesRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<PurchaseInvoiceModel>>>>
  getPurchaseInvoices(Map<String, dynamic> query) async {
    return await _safeApi.call(apiCall: _client.getPurchaseInvoices(query));
  }

  Future<Either<Failure, BaseResponse<PurchaseInvoiceModel>>>
  getPurchaseInvoice(int id) async {
    return await _safeApi.call(apiCall: _client.getPurchaseInvoice(id));
  }

  Future<Either<Failure, BaseResponse<SavePurchaseResultModel>>>
  addPurchaseInvoice(PurchaseInvoiceRequest body) async {
    return await _safeApi.call(apiCall: _client.addPurchaseInvoice(body));
  }

  Future<Either<Failure, BaseResponse<SavePurchaseResultModel>>>
  updatePurchaseInvoice(int id, PurchaseInvoiceRequest body) async {
    return await _safeApi.call(
      apiCall: _client.updatePurchaseInvoice(id, body),
    );
  }

  Future<Either<Failure, BaseResponse<bool>>> deletePurchaseInvoice(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.deletePurchaseInvoice(id));
  }

  Future<Either<Failure, BaseResponse<List<PurchaseReturnModel>>>>
  getPurchaseReturns(Map<String, dynamic> query) async {
    return await _safeApi.call(apiCall: _client.getPurchaseReturns(query));
  }

  Future<Either<Failure, BaseResponse<PurchaseReturnModel>>> getPurchaseReturn(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.getPurchaseReturn(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addPurchaseReturn(
    PurchaseReturnRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addPurchaseReturn(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updatePurchaseReturn(
    int id,
    PurchaseReturnRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updatePurchaseReturn(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deletePurchaseReturn(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.deletePurchaseReturn(id));
  }
}
