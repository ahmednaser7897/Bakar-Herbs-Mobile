import 'package:easy_localization/easy_localization.dart';
import 'package:json_annotation/json_annotation.dart';

enum ShortageType {
  @JsonValue('LowStock')
  lowStock,
  @JsonValue('NewItem')
  newItem,
}

extension ShortageTypeExtension on ShortageType {
  // Not "name": without this import Dart would silently use its own name
  String get title => switch (this) {
    ShortageType.lowStock => 'About to run out'.tr(),
    ShortageType.newItem => 'New item'.tr(),
  };

  String get value => switch (this) {
    ShortageType.lowStock => 'LowStock',
    ShortageType.newItem => 'NewItem',
  };
}
