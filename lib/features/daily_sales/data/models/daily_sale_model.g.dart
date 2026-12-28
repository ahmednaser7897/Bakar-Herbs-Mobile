// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_sale_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailySaleModel _$DailySaleModelFromJson(Map<String, dynamic> json) =>
    DailySaleModel(
      id: (json['id'] as num?)?.toInt(),
      saleDate: json['saleDate'] as String?,
      cashAmount: (json['cashAmount'] as num?)?.toDouble(),
      walletAmount: (json['walletAmount'] as num?)?.toDouble(),
      instapayAmount: (json['instapayAmount'] as num?)?.toDouble(),
      total: (json['total'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
      createdByName: json['createdByName'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$DailySaleModelToJson(DailySaleModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'saleDate': ?instance.saleDate,
      'cashAmount': ?instance.cashAmount,
      'walletAmount': ?instance.walletAmount,
      'instapayAmount': ?instance.instapayAmount,
      'total': ?instance.total,
      'notes': ?instance.notes,
      'createdByName': ?instance.createdByName,
      'createdAt': ?instance.createdAt,
    };

DailySaleRequest _$DailySaleRequestFromJson(Map<String, dynamic> json) =>
    DailySaleRequest(
      saleDate: json['saleDate'] as String?,
      cashAmount: (json['cashAmount'] as num?)?.toDouble(),
      walletAmount: (json['walletAmount'] as num?)?.toDouble(),
      instapayAmount: (json['instapayAmount'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$DailySaleRequestToJson(DailySaleRequest instance) =>
    <String, dynamic>{
      'saleDate': ?instance.saleDate,
      'cashAmount': ?instance.cashAmount,
      'walletAmount': ?instance.walletAmount,
      'instapayAmount': ?instance.instapayAmount,
      'notes': ?instance.notes,
    };
