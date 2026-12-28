import 'package:easy_localization/easy_localization.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/models/base_response.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/expenses/data/repository/expenses_repository.dart';
import 'package:bakar_herbs/features/lookups/data/repository/lookups_repository.dart';
import 'package:bakar_herbs/features/products/data/repository/products_repository.dart';
import 'package:bakar_herbs/features/suppliers/data/repository/suppliers_repository.dart';

// Where the lists of AppPickerField come from
class Pickers {
  static ApiResult<List<PickerItem>> _map<T>(
    ApiResult<List<T>> request,
    PickerItem Function(T) toItem,
  ) async {
    final result = await request;
    return result.map(
      (r) => BaseResponse(
        r.statusCode,
        r.status,
        r.message,
        r.pagination,
        (r.data ?? []).map(toItem).toList(),
      ),
    );
  }

  static ApiResult<List<PickerItem>> categories(Map<String, dynamic> query) =>
      _map(
        getIt<LookupsRepository>().getCategories(query),
        (x) => PickerItem(id: x.id!, title: x.name ?? '', data: x),
      );

  static ApiResult<List<PickerItem>> brands(Map<String, dynamic> query) => _map(
    getIt<LookupsRepository>().getBrands(query),
    (x) => PickerItem(id: x.id!, title: x.name ?? '', data: x),
  );

  static ApiResult<List<PickerItem>> units(Map<String, dynamic> query) => _map(
    getIt<LookupsRepository>().getUnits(query),
    (x) => PickerItem(id: x.id!, title: x.name ?? '', data: x),
  );

  static ApiResult<List<PickerItem>> expenseTypes(Map<String, dynamic> query) =>
      _map(
        getIt<LookupsRepository>().getExpenseTypes(query),
        (x) => PickerItem(id: x.id!, title: x.name ?? '', data: x),
      );

  static ApiResult<List<PickerItem>> suppliers(Map<String, dynamic> query) =>
      _map(
        getIt<SuppliersRepository>().getSuppliers(query),
        (x) => PickerItem(
          id: x.id!,
          title: x.name ?? '',
          subtitle: (x.remaining ?? 0) == 0
              ? null
              : '${'Remaining'.tr()}: ${FormatHelper.money(x.remaining)}',
          data: x,
        ),
      );

  static ApiResult<List<PickerItem>> workers(Map<String, dynamic> query) =>
      _map(
        getIt<ExpensesRepository>().getWorkers({...query, 'isActive': true}),
        (x) => PickerItem(id: x.id!, title: x.name ?? '', data: x),
      );

  static ApiResult<List<PickerItem>> products(Map<String, dynamic> query) =>
      _map(
        getIt<ProductsRepository>().getProducts({...query, 'isActive': true}),
        (x) => PickerItem(
          id: x.id!,
          title: x.name ?? '',
          subtitle:
              '${FormatHelper.money(x.retailPrice)} / ${x.baseUnitName ?? ''}',
          data: x,
        ),
      );
}
