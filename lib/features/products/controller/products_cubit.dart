import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/product_model.dart';
import '../data/repository/products_repository.dart';

@injectable
class ProductsCubit extends ListCubit<ProductModel> {
  final ProductsRepository _repository;
  ProductsCubit(this._repository);

  static ProductsCubit get(BuildContext context) =>
      context.read<ProductsCubit>();

  @override
  ApiResult<List<ProductModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getProducts(query);

  @override
  ApiResult<bool> deleteItem(ProductModel item) =>
      _repository.deleteProduct(item.id!);
}
