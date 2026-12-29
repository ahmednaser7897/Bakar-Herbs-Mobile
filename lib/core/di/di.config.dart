// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter/material.dart' as _i409;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i973;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../data/storage/local/app_prefs.dart' as _i74;
import '../../features/addresses/data/repository/addresses_repository.dart'
    as _i1004;
import '../../features/auth/data/repository/auth_repository.dart' as _i104;
import '../../features/customer_invoices/controller/customer_invoice_form_cubit.dart'
    as _i763;
import '../../features/customer_invoices/controller/customer_invoices_cubit.dart'
    as _i414;
import '../../features/customer_invoices/data/repository/customer_invoices_repository.dart'
    as _i684;
import '../../features/daily_sales/controller/daily_sales_cubit.dart' as _i515;
import '../../features/daily_sales/data/repository/daily_sales_repository.dart'
    as _i619;
import '../../features/expenses/controller/advances_cubit.dart' as _i705;
import '../../features/expenses/controller/expenses_cubit.dart' as _i822;
import '../../features/expenses/controller/withdrawals_cubit.dart' as _i314;
import '../../features/expenses/controller/workers_cubit.dart' as _i891;
import '../../features/expenses/data/repository/expenses_repository.dart'
    as _i44;
import '../../features/lookups/controller/brands_cubit.dart' as _i931;
import '../../features/lookups/controller/categories_cubit.dart' as _i954;
import '../../features/lookups/controller/expense_types_cubit.dart' as _i676;
import '../../features/lookups/controller/units_cubit.dart' as _i294;
import '../../features/lookups/data/repository/lookups_repository.dart' as _i63;
import '../../features/main_screen/controller/main_screen_cubit.dart' as _i97;
import '../../features/offers/controller/offers_cubit.dart' as _i453;
import '../../features/offers/data/repository/offers_repository.dart' as _i1003;
import '../../features/products/controller/products_cubit.dart' as _i101;
import '../../features/products/data/repository/products_repository.dart'
    as _i624;
import '../../features/purchases/controller/purchase_invoices_cubit.dart'
    as _i870;
import '../../features/purchases/controller/purchase_returns_cubit.dart'
    as _i646;
import '../../features/purchases/data/repository/purchases_repository.dart'
    as _i402;
import '../../features/reports/data/repository/reports_repository.dart'
    as _i719;
import '../../features/settings/data/repository/settings_repository.dart'
    as _i87;
import '../../features/shortages/controller/shortages_cubit.dart' as _i706;
import '../../features/shortages/data/repository/shortages_repository.dart'
    as _i465;
import '../../features/suppliers/controller/payments_cubit.dart' as _i207;
import '../../features/suppliers/controller/suppliers_cubit.dart' as _i264;
import '../../features/suppliers/data/repository/suppliers_repository.dart'
    as _i718;
import '../app_cubit/app_cubit.dart' as _i962;
import '../network/network_info.dart' as _i932;
import '../network/save_api.dart' as _i871;
import 'module/di_module.dart' as _i495;
import 'module/dio_module.dart' as _i556;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final dIModule = _$DIModule();
  final dioModule = _$DioModule();
  await gh.factoryAsync<_i460.SharedPreferences>(
    () => dIModule.prefs,
    preResolve: true,
  );
  gh.factory<_i973.InternetConnectionChecker>(() => dIModule.connectionChecker);
  gh.factory<_i409.Key>(() => dIModule.getKey());
  gh.factory<_i97.MainScreenCubit>(() => _i97.MainScreenCubit());
  gh.factory<_i932.NetworkInfo>(
    () => _i932.NetworkInfoImpl(gh<_i973.InternetConnectionChecker>()),
  );
  gh.factory<_i871.SafeApi>(() => _i871.SafeApi(gh<_i932.NetworkInfo>()));
  gh.singleton<_i74.AppPreferences>(
    () => _i74.AppPreferences(gh<_i460.SharedPreferences>()),
  );
  gh.singleton<_i962.AppCubit>(() => _i962.AppCubit(gh<_i74.AppPreferences>()));
  await gh.factoryAsync<_i361.Dio>(
    () => dioModule.getDio(gh<_i74.AppPreferences>()),
    preResolve: true,
  );
  gh.factory<_i63.LookupsServiceClient>(
    () => dIModule.getLookupsServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i624.ProductsServiceClient>(
    () => dIModule.getProductsServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i718.SuppliersServiceClient>(
    () => dIModule.getSuppliersServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i402.PurchasesServiceClient>(
    () => dIModule.getPurchasesServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i619.DailySalesServiceClient>(
    () => dIModule.getDailySalesServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i44.ExpensesServiceClient>(
    () => dIModule.getExpensesServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i1003.OffersServiceClient>(
    () => dIModule.getOffersServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i684.CustomerInvoicesServiceClient>(
    () => dIModule.getCustomerInvoicesServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i465.ShortagesServiceClient>(
    () => dIModule.getShortagesServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i719.ReportsServiceClient>(
    () => dIModule.getReportsServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i87.SettingsServiceClient>(
    () => dIModule.getSettingsServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i1004.AddressesServiceClient>(
    () => dIModule.getAddressesServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i104.AuthServiceClient>(
    () => dIModule.getAuthServiceClient(gh<_i361.Dio>()),
  );
  gh.factory<_i684.CustomerInvoicesRepository>(
    () => _i684.CustomerInvoicesRepository(
      gh<_i684.CustomerInvoicesServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i718.SuppliersRepository>(
    () => _i718.SuppliersRepository(
      gh<_i718.SuppliersServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i1004.AddressesRepository>(
    () => _i1004.AddressesRepository(
      gh<_i1004.AddressesServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i402.PurchasesRepository>(
    () => _i402.PurchasesRepository(
      gh<_i402.PurchasesServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i207.PaymentsCubit>(
    () => _i207.PaymentsCubit(gh<_i718.SuppliersRepository>()),
  );
  gh.factory<_i264.SuppliersCubit>(
    () => _i264.SuppliersCubit(gh<_i718.SuppliersRepository>()),
  );
  gh.factory<_i719.ReportsRepository>(
    () => _i719.ReportsRepository(
      gh<_i719.ReportsServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i465.ShortagesRepository>(
    () => _i465.ShortagesRepository(
      gh<_i465.ShortagesServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i104.AuthRepository>(
    () => _i104.AuthRepository(
      gh<_i104.AuthServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i619.DailySalesRepository>(
    () => _i619.DailySalesRepository(
      gh<_i619.DailySalesServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i706.ShortagesCubit>(
    () => _i706.ShortagesCubit(gh<_i465.ShortagesRepository>()),
  );
  gh.factory<_i515.DailySalesCubit>(
    () => _i515.DailySalesCubit(gh<_i619.DailySalesRepository>()),
  );
  gh.factory<_i87.SettingsRepository>(
    () => _i87.SettingsRepository(
      gh<_i87.SettingsServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i624.ProductsRepository>(
    () => _i624.ProductsRepository(
      gh<_i624.ProductsServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i414.CustomerInvoicesCubit>(
    () => _i414.CustomerInvoicesCubit(gh<_i684.CustomerInvoicesRepository>()),
  );
  gh.factory<_i1003.OffersRepository>(
    () => _i1003.OffersRepository(
      gh<_i1003.OffersServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i44.ExpensesRepository>(
    () => _i44.ExpensesRepository(
      gh<_i44.ExpensesServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i63.LookupsRepository>(
    () => _i63.LookupsRepository(
      gh<_i63.LookupsServiceClient>(),
      gh<_i871.SafeApi>(),
    ),
  );
  gh.factory<_i101.ProductsCubit>(
    () => _i101.ProductsCubit(gh<_i624.ProductsRepository>()),
  );
  gh.factory<_i453.OffersCubit>(
    () => _i453.OffersCubit(gh<_i1003.OffersRepository>()),
  );
  gh.factory<_i870.PurchaseInvoicesCubit>(
    () => _i870.PurchaseInvoicesCubit(gh<_i402.PurchasesRepository>()),
  );
  gh.factory<_i646.PurchaseReturnsCubit>(
    () => _i646.PurchaseReturnsCubit(gh<_i402.PurchasesRepository>()),
  );
  gh.factory<_i763.CustomerInvoiceFormCubit>(
    () => _i763.CustomerInvoiceFormCubit(
      gh<_i684.CustomerInvoicesRepository>(),
      gh<_i1003.OffersRepository>(),
    ),
  );
  gh.factory<_i705.AdvancesCubit>(
    () => _i705.AdvancesCubit(gh<_i44.ExpensesRepository>()),
  );
  gh.factory<_i822.ExpensesCubit>(
    () => _i822.ExpensesCubit(gh<_i44.ExpensesRepository>()),
  );
  gh.factory<_i314.WithdrawalsCubit>(
    () => _i314.WithdrawalsCubit(gh<_i44.ExpensesRepository>()),
  );
  gh.factory<_i891.WorkersCubit>(
    () => _i891.WorkersCubit(gh<_i44.ExpensesRepository>()),
  );
  gh.factory<_i931.BrandsCubit>(
    () => _i931.BrandsCubit(gh<_i63.LookupsRepository>()),
  );
  gh.factory<_i954.CategoriesCubit>(
    () => _i954.CategoriesCubit(gh<_i63.LookupsRepository>()),
  );
  gh.factory<_i676.ExpenseTypesCubit>(
    () => _i676.ExpenseTypesCubit(gh<_i63.LookupsRepository>()),
  );
  gh.factory<_i294.UnitsCubit>(
    () => _i294.UnitsCubit(gh<_i63.LookupsRepository>()),
  );
  return getIt;
}

class _$DIModule extends _i495.DIModule {}

class _$DioModule extends _i556.DioModule {}
