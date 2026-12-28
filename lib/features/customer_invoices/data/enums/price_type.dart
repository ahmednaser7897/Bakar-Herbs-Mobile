import 'package:easy_localization/easy_localization.dart';
import 'package:json_annotation/json_annotation.dart';

enum PriceType {
  @JsonValue('Retail')
  retail,
  @JsonValue('Wholesale')
  wholesale,
  @JsonValue('Offer')
  offer,
  @JsonValue('Manual')
  manual,
}

extension PriceTypeExtension on PriceType {
  // Not "name": without this import Dart would silently use its own name
  String get title => switch (this) {
    PriceType.retail => 'Retail'.tr(),
    PriceType.wholesale => 'Wholesale'.tr(),
    PriceType.offer => 'Offer'.tr(),
    PriceType.manual => 'Edited price'.tr(),
  };

  String get value => switch (this) {
    PriceType.retail => 'Retail',
    PriceType.wholesale => 'Wholesale',
    PriceType.offer => 'Offer',
    PriceType.manual => 'Manual',
  };
}
