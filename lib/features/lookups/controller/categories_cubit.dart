import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/category_model.dart';
import '../data/repository/lookups_repository.dart';

@injectable
class CategoriesCubit extends ListCubit<CategoryModel> {
  final LookupsRepository _repository;
  CategoriesCubit(this._repository);

  static CategoriesCubit get(BuildContext context) =>
      context.read<CategoriesCubit>();

  @override
  ApiResult<List<CategoryModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getCategories(query);

  @override
  ApiResult<bool> deleteItem(CategoryModel item) =>
      _repository.deleteCategory(item.id!);
}
