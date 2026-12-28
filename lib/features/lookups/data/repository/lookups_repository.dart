import 'dart:io';

import 'package:bakar_herbs/core/api_urls.dart';
import 'package:bakar_herbs/core/network/error_handler.dart';
import 'package:bakar_herbs/core/network/save_api.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/lookups/data/models/brand_model.dart';
import 'package:bakar_herbs/features/lookups/data/models/category_model.dart';
import 'package:bakar_herbs/features/lookups/data/models/expense_type_model.dart';
import 'package:bakar_herbs/features/lookups/data/models/unit_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart' hide Headers;
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'lookups_repository.g.dart';

@RestApi()
abstract class LookupsServiceClient {
  factory LookupsServiceClient(Dio dio, {String baseUrl}) =
      _LookupsServiceClient;

  @GET(ApiUrls.categories)
  Future<BaseResponse<List<CategoryModel>>> getCategories(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.categories}/{id}')
  Future<BaseResponse<CategoryModel>> getCategory(@Path() int id);

  @POST(ApiUrls.categories)
  Future<BaseResponse<int>> addCategory(@Body() CategoryRequest body);

  @PUT('${ApiUrls.categories}/{id}')
  Future<BaseResponse<bool>> updateCategory(
    @Path() int id,
    @Body() CategoryRequest body,
  );

  @DELETE('${ApiUrls.categories}/{id}')
  Future<BaseResponse<bool>> deleteCategory(@Path() int id);

  @GET(ApiUrls.brands)
  Future<BaseResponse<List<BrandModel>>> getBrands(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.brands}/{id}')
  Future<BaseResponse<BrandModel>> getBrand(@Path() int id);

  @POST(ApiUrls.brands)
  Future<BaseResponse<int>> addBrand(@Body() BrandRequest body);

  @PUT('${ApiUrls.brands}/{id}')
  Future<BaseResponse<bool>> updateBrand(
    @Path() int id,
    @Body() BrandRequest body,
  );

  @DELETE('${ApiUrls.brands}/{id}')
  Future<BaseResponse<bool>> deleteBrand(@Path() int id);

  @GET(ApiUrls.units)
  Future<BaseResponse<List<UnitModel>>> getUnits(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.units}/{id}')
  Future<BaseResponse<UnitModel>> getUnit(@Path() int id);

  @POST(ApiUrls.units)
  Future<BaseResponse<int>> addUnit(@Body() UnitRequest body);

  @PUT('${ApiUrls.units}/{id}')
  Future<BaseResponse<bool>> updateUnit(
    @Path() int id,
    @Body() UnitRequest body,
  );

  @DELETE('${ApiUrls.units}/{id}')
  Future<BaseResponse<bool>> deleteUnit(@Path() int id);

  @GET(ApiUrls.expenseTypes)
  Future<BaseResponse<List<ExpenseTypeModel>>> getExpenseTypes(
    @Queries() Map<String, dynamic> query,
  );

  @GET('${ApiUrls.expenseTypes}/{id}')
  Future<BaseResponse<ExpenseTypeModel>> getExpenseType(@Path() int id);

  @POST(ApiUrls.expenseTypes)
  Future<BaseResponse<int>> addExpenseType(@Body() ExpenseTypeRequest body);

  @PUT('${ApiUrls.expenseTypes}/{id}')
  Future<BaseResponse<bool>> updateExpenseType(
    @Path() int id,
    @Body() ExpenseTypeRequest body,
  );

  @DELETE('${ApiUrls.expenseTypes}/{id}')
  Future<BaseResponse<bool>> deleteExpenseType(@Path() int id);

  @MultiPart()
  @POST(ApiUrls.upload)
  Future<BaseResponse<String>> uploadImage(@Part(name: 'file') File file);
}

@injectable
class LookupsRepository {
  final LookupsServiceClient _client;
  final SafeApi _safeApi;
  LookupsRepository(this._client, this._safeApi);

  Future<Either<Failure, BaseResponse<List<CategoryModel>>>> getCategories(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getCategories(query));
  }

  Future<Either<Failure, BaseResponse<CategoryModel>>> getCategory(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.getCategory(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addCategory(
    CategoryRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addCategory(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateCategory(
    int id,
    CategoryRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateCategory(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteCategory(int id) async {
    return await _safeApi.call(apiCall: _client.deleteCategory(id));
  }

  Future<Either<Failure, BaseResponse<List<BrandModel>>>> getBrands(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getBrands(query));
  }

  Future<Either<Failure, BaseResponse<BrandModel>>> getBrand(int id) async {
    return await _safeApi.call(apiCall: _client.getBrand(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addBrand(BrandRequest body) async {
    return await _safeApi.call(apiCall: _client.addBrand(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateBrand(
    int id,
    BrandRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateBrand(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteBrand(int id) async {
    return await _safeApi.call(apiCall: _client.deleteBrand(id));
  }

  Future<Either<Failure, BaseResponse<List<UnitModel>>>> getUnits(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getUnits(query));
  }

  Future<Either<Failure, BaseResponse<UnitModel>>> getUnit(int id) async {
    return await _safeApi.call(apiCall: _client.getUnit(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addUnit(UnitRequest body) async {
    return await _safeApi.call(apiCall: _client.addUnit(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateUnit(
    int id,
    UnitRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateUnit(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteUnit(int id) async {
    return await _safeApi.call(apiCall: _client.deleteUnit(id));
  }

  Future<Either<Failure, BaseResponse<List<ExpenseTypeModel>>>> getExpenseTypes(
    Map<String, dynamic> query,
  ) async {
    return await _safeApi.call(apiCall: _client.getExpenseTypes(query));
  }

  Future<Either<Failure, BaseResponse<ExpenseTypeModel>>> getExpenseType(
    int id,
  ) async {
    return await _safeApi.call(apiCall: _client.getExpenseType(id));
  }

  Future<Either<Failure, BaseResponse<int>>> addExpenseType(
    ExpenseTypeRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.addExpenseType(body));
  }

  Future<Either<Failure, BaseResponse<bool>>> updateExpenseType(
    int id,
    ExpenseTypeRequest body,
  ) async {
    return await _safeApi.call(apiCall: _client.updateExpenseType(id, body));
  }

  Future<Either<Failure, BaseResponse<bool>>> deleteExpenseType(int id) async {
    return await _safeApi.call(apiCall: _client.deleteExpenseType(id));
  }

  Future<Either<Failure, BaseResponse<String>>> uploadImage(File file) async {
    return await _safeApi.call(apiCall: _client.uploadImage(file));
  }
}
