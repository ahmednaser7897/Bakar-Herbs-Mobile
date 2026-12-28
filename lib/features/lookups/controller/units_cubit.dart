import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';

import '../data/models/unit_model.dart';
import '../data/repository/lookups_repository.dart';

@injectable
class UnitsCubit extends ListCubit<UnitModel> {
  final LookupsRepository _repository;
  UnitsCubit(this._repository);

  static UnitsCubit get(BuildContext context) => context.read<UnitsCubit>();

  @override
  ApiResult<List<UnitModel>> fetchPage(Map<String, dynamic> query) =>
      _repository.getUnits(query);

  @override
  ApiResult<bool> deleteItem(UnitModel item) =>
      _repository.deleteUnit(item.id!);
}
