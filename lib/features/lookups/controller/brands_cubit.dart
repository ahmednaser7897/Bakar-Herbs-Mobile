import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/brand_model.dart';
import '../data/repository/lookups_repository.dart';

@injectable
class BrandsCubit extends ListCubit<BrandModel> {
  final LookupsRepository _repository;
  BrandsCubit(this._repository);

  static BrandsCubit get(BuildContext context) => context.read<BrandsCubit>();

  @override
  ApiResult<List<BrandModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getBrands(query);

  @override
  ApiResult<bool> deleteItem(BrandModel item) =>
      _repository.deleteBrand(item.id!);
}
