// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeModel _$HomeModelFromJson(Map<String, dynamic> json) => HomeModel(
  today: json['today'] as String?,
  shopName: json['shopName'] as String?,
  todaySalesRecorded: json['todaySalesRecorded'] as bool?,
  todaySummary: json['todaySummary'] == null
      ? null
      : SummaryModel.fromJson(json['todaySummary'] as Map<String, dynamic>),
  monthSummary: json['monthSummary'] == null
      ? null
      : SummaryModel.fromJson(json['monthSummary'] as Map<String, dynamic>),
  lastDays: (json['lastDays'] as List<dynamic>?)
      ?.map((e) => PeriodRowModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  suppliersRemaining: (json['suppliersRemaining'] as num?)?.toDouble(),
  openShortages: (json['openShortages'] as num?)?.toInt(),
  expiringItems: (json['expiringItems'] as num?)?.toInt(),
  priceReviews: (json['priceReviews'] as num?)?.toInt(),
  runningOffers: (json['runningOffers'] as num?)?.toInt(),
);

Map<String, dynamic> _$HomeModelToJson(HomeModel instance) => <String, dynamic>{
  'today': ?instance.today,
  'shopName': ?instance.shopName,
  'todaySalesRecorded': ?instance.todaySalesRecorded,
  'todaySummary': ?instance.todaySummary?.toJson(),
  'monthSummary': ?instance.monthSummary?.toJson(),
  'lastDays': ?instance.lastDays?.map((e) => e.toJson()).toList(),
  'suppliersRemaining': ?instance.suppliersRemaining,
  'openShortages': ?instance.openShortages,
  'expiringItems': ?instance.expiringItems,
  'priceReviews': ?instance.priceReviews,
  'runningOffers': ?instance.runningOffers,
};

SummaryModel _$SummaryModelFromJson(Map<String, dynamic> json) => SummaryModel(
  from: json['from'] as String?,
  to: json['to'] as String?,
  salesCash: (json['salesCash'] as num?)?.toDouble(),
  salesWallet: (json['salesWallet'] as num?)?.toDouble(),
  salesInstapay: (json['salesInstapay'] as num?)?.toDouble(),
  sales: (json['sales'] as num?)?.toDouble(),
  purchases: (json['purchases'] as num?)?.toDouble(),
  returns: (json['returns'] as num?)?.toDouble(),
  expenses: (json['expenses'] as num?)?.toDouble(),
  profit: (json['profit'] as num?)?.toDouble(),
  withdrawals: (json['withdrawals'] as num?)?.toDouble(),
  advances: (json['advances'] as num?)?.toDouble(),
  supplierPayments: (json['supplierPayments'] as num?)?.toDouble(),
  expensesByType: (json['expensesByType'] as List<dynamic>?)
      ?.map((e) => NamedAmountModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SummaryModelToJson(
  SummaryModel instance,
) => <String, dynamic>{
  'from': ?instance.from,
  'to': ?instance.to,
  'salesCash': ?instance.salesCash,
  'salesWallet': ?instance.salesWallet,
  'salesInstapay': ?instance.salesInstapay,
  'sales': ?instance.sales,
  'purchases': ?instance.purchases,
  'returns': ?instance.returns,
  'expenses': ?instance.expenses,
  'profit': ?instance.profit,
  'withdrawals': ?instance.withdrawals,
  'advances': ?instance.advances,
  'supplierPayments': ?instance.supplierPayments,
  'expensesByType': ?instance.expensesByType?.map((e) => e.toJson()).toList(),
};

NamedAmountModel _$NamedAmountModelFromJson(Map<String, dynamic> json) =>
    NamedAmountModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$NamedAmountModelToJson(NamedAmountModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name,
      'amount': ?instance.amount,
    };

PeriodRowModel _$PeriodRowModelFromJson(Map<String, dynamic> json) =>
    PeriodRowModel(
      date: json['date'] as String?,
      sales: (json['sales'] as num?)?.toDouble(),
      purchases: (json['purchases'] as num?)?.toDouble(),
      returns: (json['returns'] as num?)?.toDouble(),
      expenses: (json['expenses'] as num?)?.toDouble(),
      profit: (json['profit'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$PeriodRowModelToJson(PeriodRowModel instance) =>
    <String, dynamic>{
      'date': ?instance.date,
      'sales': ?instance.sales,
      'purchases': ?instance.purchases,
      'returns': ?instance.returns,
      'expenses': ?instance.expenses,
      'profit': ?instance.profit,
    };

SupplierReportModel _$SupplierReportModelFromJson(Map<String, dynamic> json) =>
    SupplierReportModel(
      supplierId: (json['supplierId'] as num?)?.toInt(),
      supplierName: json['supplierName'] as String?,
      purchases: (json['purchases'] as num?)?.toDouble(),
      returns: (json['returns'] as num?)?.toDouble(),
      paid: (json['paid'] as num?)?.toDouble(),
      remaining: (json['remaining'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$SupplierReportModelToJson(
  SupplierReportModel instance,
) => <String, dynamic>{
  'supplierId': ?instance.supplierId,
  'supplierName': ?instance.supplierName,
  'purchases': ?instance.purchases,
  'returns': ?instance.returns,
  'paid': ?instance.paid,
  'remaining': ?instance.remaining,
};

WorkerReportModel _$WorkerReportModelFromJson(Map<String, dynamic> json) =>
    WorkerReportModel(
      workerId: (json['workerId'] as num?)?.toInt(),
      workerName: json['workerName'] as String?,
      salaries: (json['salaries'] as num?)?.toDouble(),
      advances: (json['advances'] as num?)?.toDouble(),
      deducted: (json['deducted'] as num?)?.toDouble(),
      advancesRemaining: (json['advancesRemaining'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$WorkerReportModelToJson(WorkerReportModel instance) =>
    <String, dynamic>{
      'workerId': ?instance.workerId,
      'workerName': ?instance.workerName,
      'salaries': ?instance.salaries,
      'advances': ?instance.advances,
      'deducted': ?instance.deducted,
      'advancesRemaining': ?instance.advancesRemaining,
    };

ExpiringItemModel _$ExpiringItemModelFromJson(Map<String, dynamic> json) =>
    ExpiringItemModel(
      id: (json['id'] as num?)?.toInt(),
      productId: (json['productId'] as num?)?.toInt(),
      productName: json['productName'] as String?,
      expiryDate: json['expiryDate'] as String?,
      daysLeft: (json['daysLeft'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toDouble(),
      unitName: json['unitName'] as String?,
      purchaseInvoiceId: (json['purchaseInvoiceId'] as num?)?.toInt(),
      purchaseDate: json['purchaseDate'] as String?,
      supplierName: json['supplierName'] as String?,
    );

Map<String, dynamic> _$ExpiringItemModelToJson(ExpiringItemModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'productId': ?instance.productId,
      'productName': ?instance.productName,
      'expiryDate': ?instance.expiryDate,
      'daysLeft': ?instance.daysLeft,
      'quantity': ?instance.quantity,
      'unitName': ?instance.unitName,
      'purchaseInvoiceId': ?instance.purchaseInvoiceId,
      'purchaseDate': ?instance.purchaseDate,
      'supplierName': ?instance.supplierName,
    };
