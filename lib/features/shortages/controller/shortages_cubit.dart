import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/shortage_model.dart';
import '../data/repository/shortages_repository.dart';

@injectable
class ShortagesCubit extends ListCubit<ShortageModel> {
  final ShortagesRepository _repository;
  ShortagesCubit(this._repository);

  static ShortagesCubit get(BuildContext context) =>
      context.read<ShortagesCubit>();

  @override
  ApiResult<List<ShortageModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getShortages(query);

  @override
  ApiResult<bool> deleteItem(ShortageModel item) =>
      _repository.deleteShortage(item.id!);
}
