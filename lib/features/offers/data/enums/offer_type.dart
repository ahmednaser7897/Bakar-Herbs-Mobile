import 'package:easy_localization/easy_localization.dart';
import 'package:json_annotation/json_annotation.dart';

enum OfferType {
  @JsonValue('Percent')
  percent,
  @JsonValue('Price')
  price,
  @JsonValue('Bundle')
  bundle,
}

extension OfferTypeExtension on OfferType {
  // Not "name": without this import Dart would silently use its own name
  String get title => switch (this) {
    OfferType.percent => 'Percent discount'.tr(),
    OfferType.price => 'Special price'.tr(),
    OfferType.bundle => 'Bundle'.tr(),
  };

  String get value => switch (this) {
    OfferType.percent => 'Percent',
    OfferType.price => 'Price',
    OfferType.bundle => 'Bundle',
  };
}
