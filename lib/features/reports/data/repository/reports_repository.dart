import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/reports/data/models/report_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'reports_repository.g.dart';

@RestApi()
abstract class ReportsServiceClient {
  factory ReportsServiceClient(Dio dio, {String baseUrl}) =
      _ReportsServiceClient;

  @GET('${ApiUrls.reports}/home')
  Future<BaseResponse<HomeModel>> getHome();

  @GET('${ApiUrls.reports}/summary')
  Future<BaseResponse<SummaryModel>> getSummary(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.reports}/periods')
  Future<BaseResponse<List<PeriodRowModel>>> getPeriods(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.reports}/suppliers')
  Future<BaseResponse<List<SupplierReportModel>>> getSuppliersReport(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.reports}/workers')
  Future<BaseResponse<List<WorkerReportModel>>> getWorkersReport(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.reports}/expiring')
  Future<BaseResponse<List<ExpiringItemModel>>> getExpiringItems();

  @PUT('${ApiUrls.reports}/expiring/{id}/handled')
  Future<BaseResponse<bool>> setExpiringHandled(@Path() int id);
}

@injectable
class ReportsRepository {
  final ReportsServiceClient _client;
  final SafeApi _safeApi;
  ReportsRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<HomeModel>>> getHome() async {
    return await _safeApi.call(apiCall: _client.getHome());
  }

  Future<Either<Failure, BaseResponse<SummaryModel>>> getSummary(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getSummary(query));
  }

  Future<Either<Failure, BaseResponse<List<PeriodRowModel>>>> getPeriods(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getPeriods(query));
  }

  Future<Either<Failure, BaseResponse<List<SupplierReportModel>>>>
  getSuppliersReport(Map<String, dynamic> query) async {
    return await _safeApi.call(apiCall: _client.getSuppliersReport(query));
  }

  Future<Either<Failure, BaseResponse<List<WorkerReportModel>>>>
  getWorkersReport(Map<String, dynamic> query) async {
    return await _safeApi.call(apiCall: _client.getWorkersReport(query));
  }

  Future<Either<Failure, BaseResponse<List<ExpiringItemModel>>>>
  getExpiringItems() async {
    return await _safeApi.call(apiCall: _client.getExpiringItems());
  }

  Future<Either<Failure, BaseResponse<bool>>> setExpiringHandled(int id) async {
    return await _safeApi.call(apiCall: _client.setExpiringHandled(id));
  }
}
