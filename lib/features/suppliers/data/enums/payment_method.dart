import 'package:easy_localization/easy_localization.dart';
import 'package:json_annotation/json_annotation.dart';

enum PaymentMethod {
  @JsonValue('Cash')
  cash,
  @JsonValue('Wallet')
  wallet,
  @JsonValue('Instapay')
  instapay,
}

extension PaymentMethodExtension on PaymentMethod {
  // Not "name": without this import Dart would silently use its own name
  String get title => switch (this) {
    PaymentMethod.cash => 'Cash'.tr(),
    PaymentMethod.wallet => 'Wallet'.tr(),
    PaymentMethod.instapay => 'Instapay'.tr(),
  };

  String get value => switch (this) {
    PaymentMethod.cash => 'Cash',
    PaymentMethod.wallet => 'Wallet',
    PaymentMethod.instapay => 'Instapay',
  };
}
