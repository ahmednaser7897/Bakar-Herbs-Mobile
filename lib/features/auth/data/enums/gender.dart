import 'package:easy_localization/easy_localization.dart';
import 'package:json_annotation/json_annotation.dart';

enum Gender {
  @JsonValue('Male')
  male,
  @JsonValue('Female')
  female,
}

extension GenderExtension on Gender {
  String get title => switch (this) {
    Gender.male => 'Male'.tr(),
    Gender.female => 'Female'.tr(),
  };
}
