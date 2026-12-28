// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'owner_withdrawal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OwnerWithdrawalModel _$OwnerWithdrawalModelFromJson(
  Map<String, dynamic> json,
) => OwnerWithdrawalModel(
  id: (json['id'] as num?)?.toInt(),
  amount: (json['amount'] as num?)?.toDouble(),
  withdrawalDate: json['withdrawalDate'] as String?,
  notes: json['notes'] as String?,
  createdByName: json['createdByName'] as String?,
  createdAt: json['createdAt'] as String?,
);

Map<String, dynamic> _$OwnerWithdrawalModelToJson(
  OwnerWithdrawalModel instance,
) => <String, dynamic>{
  'id': ?instance.id,
  'amount': ?instance.amount,
  'withdrawalDate': ?instance.withdrawalDate,
  'notes': ?instance.notes,
  'createdByName': ?instance.createdByName,
  'createdAt': ?instance.createdAt,
};

OwnerWithdrawalRequest _$OwnerWithdrawalRequestFromJson(
  Map<String, dynamic> json,
) => OwnerWithdrawalRequest(
  amount: (json['amount'] as num?)?.toDouble(),
  withdrawalDate: json['withdrawalDate'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$OwnerWithdrawalRequestToJson(
  OwnerWithdrawalRequest instance,
) => <String, dynamic>{
  'amount': ?instance.amount,
  'withdrawalDate': ?instance.withdrawalDate,
  'notes': ?instance.notes,
};
