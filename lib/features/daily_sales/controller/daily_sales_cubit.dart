import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/daily_sale_model.dart';
import '../data/repository/daily_sales_repository.dart';

@injectable
class DailySalesCubit extends ListCubit<DailySaleModel> {
  final DailySalesRepository _repository;
  DailySalesCubit(this._repository);

  static DailySalesCubit get(BuildContext context) =>
      context.read<DailySalesCubit>();

  @override
  ApiResult<List<DailySaleModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getDailySales(query);

  @override
  ApiResult<bool> deleteItem(DailySaleModel item) =>
      _repository.deleteDailySale(item.id!);
}
