import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/customer_invoices/data/models/customer_invoice_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'customer_invoices_repository.g.dart';

@RestApi()
abstract class CustomerInvoicesServiceClient {
  factory CustomerInvoicesServiceClient(Dio dio, {String baseUrl}) =
      _CustomerInvoicesServiceClient;

  @GET(ApiUrls.customerInvoices)
  Future<BaseResponse<List<CustomerInvoiceModel>>> getCustomerInvoices(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.customerInvoices}/{id}')
  Future<BaseResponse<CustomerInvoiceModel>> getCustomerInvoice(@Path() int id);

  @POST(ApiUrls.customerInvoices)
  Future<BaseResponse<int>> addCustomerInvoice(
    @Body() CustomerInvoiceRequest body,
  );

  @DELETE('${ApiUrls.customerInvoices}/{id}')
  Future<BaseResponse<bool>> deleteCustomerInvoice(@Path() int id);

  @POST('${ApiUrls.customerInvoices}/quote')
  Future<BaseResponse<CustomerInvoiceModel>> getQuote(
    @Body() CustomerInvoiceRequest body,
  );
}

@injectable
class CustomerInvoicesRepository {
  final CustomerInvoicesServiceClient _client;
  final SafeApi _safeApi;
  CustomerInvoicesRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<CustomerInvoiceModel>>>>
  getCustomerInvoices(Map<String, dynamic> query) async {
    return await _safeApi.call(apiCall: _client.getCustomerInvoices(query));
  }

  Future<Either<Failure, BaseResponse<CustomerInvoiceModel>>>
  getCustomerInvoice(int id) async {
    return await _safeApi.call(apiCall: _client.getCustomerInvoice(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addCustomerInvoice(
    CustomerInvoiceRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addCustomerInvoice(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteCustomerInvoice(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.deleteCustomerInvoice(id));
  }

  Future<Either<Failure, BaseResponse<CustomerInvoiceModel>>> getQuote(
    CustomerInvoiceRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.getQuote(body));
  }
}
