import 'package:easy_localization/easy_localization.dart';
import 'package:json_annotation/json_annotation.dart';

enum UnitType {
  @JsonValue('Weight')
  weight,
  @JsonValue('Piece')
  piece,
  @JsonValue('Pack')
  pack,
}

extension UnitTypeExtension on UnitType {
  // Not "name": without this import Dart would silently use its own name
  String get title => switch (this) {
    UnitType.weight => 'By weight'.tr(),
    UnitType.piece => 'By piece'.tr(),
    UnitType.pack => 'Pack'.tr(),
  };

  String get value => switch (this) {
    UnitType.weight => 'Weight',
    UnitType.piece => 'Piece',
    UnitType.pack => 'Pack',
  };
}
