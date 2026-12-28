import '../enums/unit_type.dart';

enum LookupType { category, brand, unit, expenseType }

// What the form of categories, brands, units and expense types works with
class LookupData {
  final int id;
  final String? nameAr;
  final String? nameEn;
  final String? description;
  final String? imageUrl;
  final UnitType? unitType;
  const LookupData({
    required this.id,
    this.nameAr,
    this.nameEn,
    this.description,
    this.imageUrl,
    this.unitType,
  });
}
