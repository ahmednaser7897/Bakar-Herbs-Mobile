import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/expenses/data/models/expense_model.dart';
import 'package:bakar_herbs/features/expenses/data/models/owner_withdrawal_model.dart';
import 'package:bakar_herbs/features/expenses/data/models/worker_advance_model.dart';
import 'package:bakar_herbs/features/expenses/data/models/worker_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'expenses_repository.g.dart';

@RestApi()
abstract class ExpensesServiceClient {
  factory ExpensesServiceClient(Dio dio, {String baseUrl}) =
      _ExpensesServiceClient;

  @GET(ApiUrls.expenses)
  Future<BaseResponse<List<ExpenseModel>>> getExpenses(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.expenses}/{id}')
  Future<BaseResponse<ExpenseModel>> getExpense(@Path() int id);

  @POST(ApiUrls.expenses)
  Future<BaseResponse<int>> addExpense(@Body() ExpenseRequest body);

  @PUT('${ApiUrls.expenses}/{id}')
  Future<BaseResponse<bool>> updateExpense(
    @Path() int id,
    @Body() ExpenseRequest body,
  );

  @DELETE('${ApiUrls.expenses}/{id}')
  Future<BaseResponse<bool>> deleteExpense(@Path() int id);

  @GET(ApiUrls.workers)
  Future<BaseResponse<List<WorkerModel>>> getWorkers(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.workers}/{id}')
  Future<BaseResponse<WorkerModel>> getWorker(@Path() int id);

  @POST(ApiUrls.workers)
  Future<BaseResponse<int>> addWorker(@Body() WorkerRequest body);

  @PUT('${ApiUrls.workers}/{id}')
  Future<BaseResponse<bool>> updateWorker(
    @Path() int id,
    @Body() WorkerRequest body,
  );

  @DELETE('${ApiUrls.workers}/{id}')
  Future<BaseResponse<bool>> deleteWorker(@Path() int id);

  @GET(ApiUrls.workerAdvances)
  Future<BaseResponse<List<WorkerAdvanceModel>>> getAdvances(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.workerAdvances}/{id}')
  Future<BaseResponse<WorkerAdvanceModel>> getAdvance(@Path() int id);

  @POST(ApiUrls.workerAdvances)
  Future<BaseResponse<int>> addAdvance(@Body() WorkerAdvanceRequest body);

  @PUT('${ApiUrls.workerAdvances}/{id}')
  Future<BaseResponse<bool>> updateAdvance(
    @Path() int id,
    @Body() WorkerAdvanceRequest body,
  );

  @DELETE('${ApiUrls.workerAdvances}/{id}')
  Future<BaseResponse<bool>> deleteAdvance(@Path() int id);

  @GET(ApiUrls.ownerWithdrawals)
  Future<BaseResponse<List<OwnerWithdrawalModel>>> getWithdrawals(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.ownerWithdrawals}/{id}')
  Future<BaseResponse<OwnerWithdrawalModel>> getWithdrawal(@Path() int id);

  @POST(ApiUrls.ownerWithdrawals)
  Future<BaseResponse<int>> addWithdrawal(@Body() OwnerWithdrawalRequest body);

  @PUT('${ApiUrls.ownerWithdrawals}/{id}')
  Future<BaseResponse<bool>> updateWithdrawal(
    @Path() int id,
    @Body() OwnerWithdrawalRequest body,
  );

  @DELETE('${ApiUrls.ownerWithdrawals}/{id}')
  Future<BaseResponse<bool>> deleteWithdrawal(@Path() int id);
}

@injectable
class ExpensesRepository {
  final ExpensesServiceClient _client;
  final SafeApi _safeApi;
  ExpensesRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<ExpenseModel>>>> getExpenses(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getExpenses(query));
  }

  Future<Either<Failure, BaseResponse<ExpenseModel>>> getExpense(int id) async {
    return await _safeApi.call(apiCall: _client.getExpense(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addExpense(
    ExpenseRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addExpense(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateExpense(
    int id,
    ExpenseRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateExpense(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteExpense(int id) async {
    return await _safeApi.call(apiCall: _client.deleteExpense(id));
  }

  Future<Either<Failure, BaseResponse<List<WorkerModel>>>> getWorkers(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getWorkers(query));
  }

  Future<Either<Failure, BaseResponse<WorkerModel>>> getWorker(int id) async {
    return await _safeApi.call(apiCall: _client.getWorker(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addWorker(
    WorkerRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addWorker(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateWorker(
    int id,
    WorkerRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateWorker(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteWorker(int id) async {
    return await _safeApi.call(apiCall: _client.deleteWorker(id));
  }

  Future<Either<Failure, BaseResponse<List<WorkerAdvanceModel>>>> getAdvances(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getAdvances(query));
  }

  Future<Either<Failure, BaseResponse<WorkerAdvanceModel>>> getAdvance(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.getAdvance(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addAdvance(
    WorkerAdvanceRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addAdvance(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateAdvance(
    int id,
    WorkerAdvanceRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateAdvance(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteAdvance(int id) async {
    return await _safeApi.call(apiCall: _client.deleteAdvance(id));
  }

  Future<Either<Failure, BaseResponse<List<OwnerWithdrawalModel>>>>
  getWithdrawals(Map<String, dynamic> query) async {
    return await _safeApi.call(apiCall: _client.getWithdrawals(query));
  }

  Future<Either<Failure, BaseResponse<OwnerWithdrawalModel>>> getWithdrawal(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.getWithdrawal(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addWithdrawal(
    OwnerWithdrawalRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addWithdrawal(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateWithdrawal(
    int id,
    OwnerWithdrawalRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateWithdrawal(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteWithdrawal(int id) async {
    return await _safeApi.call(apiCall: _client.deleteWithdrawal(id));
  }
}
