import 'package:bakar_herbs/features/addresses/data/repository/addresses_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/auth/data/repository/auth_repository.dart';
import '../../../features/customer_invoices/data/repository/customer_invoices_repository.dart';
import '../../../features/daily_sales/data/repository/daily_sales_repository.dart';
import '../../../features/expenses/data/repository/expenses_repository.dart';
import '../../../features/lookups/data/repository/lookups_repository.dart';
import '../../../features/offers/data/repository/offers_repository.dart';
import '../../../features/products/data/repository/products_repository.dart';
import '../../../features/purchases/data/repository/purchases_repository.dart';
import '../../../features/reports/data/repository/reports_repository.dart';
import '../../../features/settings/data/repository/settings_repository.dart';
import '../../../features/shortages/data/repository/shortages_repository.dart';
import '../../../features/suppliers/data/repository/suppliers_repository.dart';

@module
abstract class DIModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  InternetConnectionChecker get connectionChecker =>
      InternetConnectionChecker.instance;

  LookupsServiceClient getLookupsServiceClient(Dio dio) =>
      LookupsServiceClient(dio);

  ProductsServiceClient getProductsServiceClient(Dio dio) =>
      ProductsServiceClient(dio);

  SuppliersServiceClient getSuppliersServiceClient(Dio dio) =>
      SuppliersServiceClient(dio);

  PurchasesServiceClient getPurchasesServiceClient(Dio dio) =>
      PurchasesServiceClient(dio);

  DailySalesServiceClient getDailySalesServiceClient(Dio dio) =>
      DailySalesServiceClient(dio);

  ExpensesServiceClient getExpensesServiceClient(Dio dio) =>
      ExpensesServiceClient(dio);

  OffersServiceClient getOffersServiceClient(Dio dio) =>
      OffersServiceClient(dio);

  CustomerInvoicesServiceClient getCustomerInvoicesServiceClient(Dio dio) =>
      CustomerInvoicesServiceClient(dio);

  ShortagesServiceClient getShortagesServiceClient(Dio dio) =>
      ShortagesServiceClient(dio);

  ReportsServiceClient getReportsServiceClient(Dio dio) =>
      ReportsServiceClient(dio);

  SettingsServiceClient getSettingsServiceClient(Dio dio) =>
      SettingsServiceClient(dio);

  AddressesServiceClient getAddressesServiceClient(Dio dio) =>
      AddressesServiceClient(dio);

  AuthServiceClient getAuthServiceClient(Dio dio) => AuthServiceClient(dio);

  Key getKey() => UniqueKey();
}
