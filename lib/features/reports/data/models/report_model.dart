import 'package:json_annotation/json_annotation.dart';

part 'report_model.g.dart';

@JsonSerializable()
class HomeModel {
  String? today;
  String? shopName;
  bool? todaySalesRecorded;
  SummaryModel? todaySummary;
  SummaryModel? monthSummary;
  List<PeriodRowModel>? lastDays;
  double? suppliersRemaining;
  int? openShortages;
  int? expiringItems;
  int? priceReviews;
  int? runningOffers;

  HomeModel({
    this.today,
    this.shopName,
    this.todaySalesRecorded,
    this.todaySummary,
    this.monthSummary,
    this.lastDays,
    this.suppliersRemaining,
    this.openShortages,
    this.expiringItems,
    this.priceReviews,
    this.runningOffers,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) =>
      _$HomeModelFromJson(json);
  Map<String, dynamic> toJson() => _$HomeModelToJson(this);
}

@JsonSerializable()
class SummaryModel {
  String? from;
  String? to;
  double? salesCash;
  double? salesWallet;
  double? salesInstapay;
  double? sales;
  double? purchases;
  double? returns;
  double? expenses;
  double? profit;
  double? withdrawals;
  double? advances;
  double? supplierPayments;
  List<NamedAmountModel>? expensesByType;

  SummaryModel({
    this.from,
    this.to,
    this.salesCash,
    this.salesWallet,
    this.salesInstapay,
    this.sales,
    this.purchases,
    this.returns,
    this.expenses,
    this.profit,
    this.withdrawals,
    this.advances,
    this.supplierPayments,
    this.expensesByType,
  });

  factory SummaryModel.fromJson(Map<String, dynamic> json) =>
      _$SummaryModelFromJson(json);
  Map<String, dynamic> toJson() => _$SummaryModelToJson(this);
}

@JsonSerializable()
class NamedAmountModel {
  int? id;
  String? name;
  double? amount;

  NamedAmountModel({this.id, this.name, this.amount});

  factory NamedAmountModel.fromJson(Map<String, dynamic> json) =>
      _$NamedAmountModelFromJson(json);
  Map<String, dynamic> toJson() => _$NamedAmountModelToJson(this);
}

@JsonSerializable()
class PeriodRowModel {
  String? date;
  double? sales;
  double? purchases;
  double? returns;
  double? expenses;
  double? profit;

  PeriodRowModel({
    this.date,
    this.sales,
    this.purchases,
    this.returns,
    this.expenses,
    this.profit,
  });

  factory PeriodRowModel.fromJson(Map<String, dynamic> json) =>
      _$PeriodRowModelFromJson(json);
  Map<String, dynamic> toJson() => _$PeriodRowModelToJson(this);
}

@JsonSerializable()
class SupplierReportModel {
  int? supplierId;
  String? supplierName;
  double? purchases;
  double? returns;
  double? paid;
  double? remaining;

  SupplierReportModel({
    this.supplierId,
    this.supplierName,
    this.purchases,
    this.returns,
    this.paid,
    this.remaining,
  });

  factory SupplierReportModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierReportModelFromJson(json);
  Map<String, dynamic> toJson() => _$SupplierReportModelToJson(this);
}

@JsonSerializable()
class WorkerReportModel {
  int? workerId;
  String? workerName;
  double? salaries;
  double? advances;
  double? deducted;
  double? advancesRemaining;

  WorkerReportModel({
    this.workerId,
    this.workerName,
    this.salaries,
    this.advances,
    this.deducted,
    this.advancesRemaining,
  });

  factory WorkerReportModel.fromJson(Map<String, dynamic> json) =>
      _$WorkerReportModelFromJson(json);
  Map<String, dynamic> toJson() => _$WorkerReportModelToJson(this);
}

@JsonSerializable()
class ExpiringItemModel {
  int? id;
  int? productId;
  String? productName;
  String? expiryDate;
  int? daysLeft;
  double? quantity;
  String? unitName;
  int? purchaseInvoiceId;
  String? purchaseDate;
  String? supplierName;

  ExpiringItemModel({
    this.id,
    this.productId,
    this.productName,
    this.expiryDate,
    this.daysLeft,
    this.quantity,
    this.unitName,
    this.purchaseInvoiceId,
    this.purchaseDate,
    this.supplierName,
  });

  factory ExpiringItemModel.fromJson(Map<String, dynamic> json) =>
      _$ExpiringItemModelFromJson(json);
  Map<String, dynamic> toJson() => _$ExpiringItemModelToJson(this);
}
