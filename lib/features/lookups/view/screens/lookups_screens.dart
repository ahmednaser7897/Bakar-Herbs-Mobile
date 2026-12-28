import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/lookups/controller/brands_cubit.dart';
import 'package:bakar_herbs/features/lookups/controller/categories_cubit.dart';
import 'package:bakar_herbs/features/lookups/controller/expense_types_cubit.dart';
import 'package:bakar_herbs/features/lookups/controller/units_cubit.dart';
import 'package:bakar_herbs/features/lookups/data/enums/unit_type.dart';
import 'package:bakar_herbs/features/lookups/data/models/brand_model.dart';
import 'package:bakar_herbs/features/lookups/data/models/category_model.dart';
import 'package:bakar_herbs/features/lookups/data/models/expense_type_model.dart';
import 'package:bakar_herbs/features/lookups/data/models/lookup_data.dart';
import 'package:bakar_herbs/features/lookups/data/models/unit_model.dart';
import 'package:bakar_herbs/features/lookups/view/widgets/lookup_tile.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<CategoriesCubit, CategoryModel>(
      title: 'Categories'.tr(),
      create: getIt.call,
      onAdd: (context) => Navigator.pushNamed(
        context,
        Routes.lookupForm,
        arguments: {'type': LookupType.category},
      ),
      itemBuilder: (context, item, cubit) => LookupTile(
        name: item.name ?? '',
        subtitle: item.description,
        imageUrl: item.imageUrl,
        onEdit: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.lookupForm,
            arguments: {
              'type': LookupType.category,
              'item': LookupData(
                id: item.id!,
                nameAr: item.nameAr,
                nameEn: item.nameEn,
                description: item.description,
                imageUrl: item.imageUrl,
              ),
            },
          );
          if (saved == true) cubit.getAll();
        },
        onDelete: () => cubit.delete(item),
      ),
    );
  }
}

class BrandsScreen extends StatelessWidget {
  const BrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<BrandsCubit, BrandModel>(
      title: 'Brands'.tr(),
      create: getIt.call,
      onAdd: (context) => Navigator.pushNamed(
        context,
        Routes.lookupForm,
        arguments: {'type': LookupType.brand},
      ),
      itemBuilder: (context, item, cubit) => LookupTile(
        name: item.name ?? '',
        subtitle: item.description,
        imageUrl: item.imageUrl,
        onEdit: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.lookupForm,
            arguments: {
              'type': LookupType.brand,
              'item': LookupData(
                id: item.id!,
                nameAr: item.nameAr,
                nameEn: item.nameEn,
                description: item.description,
                imageUrl: item.imageUrl,
              ),
            },
          );
          if (saved == true) cubit.getAll();
        },
        onDelete: () => cubit.delete(item),
      ),
    );
  }
}

class UnitsScreen extends StatelessWidget {
  const UnitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<UnitsCubit, UnitModel>(
      title: 'Units'.tr(),
      create: getIt.call,
      onAdd: (context) => Navigator.pushNamed(
        context,
        Routes.lookupForm,
        arguments: {'type': LookupType.unit},
      ),
      itemBuilder: (context, item, cubit) => LookupTile(
        name: item.name ?? '',
        subtitle: item.type?.title,

        onEdit: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.lookupForm,
            arguments: {
              'type': LookupType.unit,
              'item': LookupData(
                id: item.id!,
                nameAr: item.nameAr,
                nameEn: item.nameEn,
                unitType: item.type,
              ),
            },
          );
          if (saved == true) cubit.getAll();
        },
        onDelete: () => cubit.delete(item),
      ),
    );
  }
}

class ExpenseTypesScreen extends StatelessWidget {
  const ExpenseTypesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppListScreen<ExpenseTypesCubit, ExpenseTypeModel>(
      title: 'Expense types'.tr(),
      create: getIt.call,
      onAdd: (context) => Navigator.pushNamed(
        context,
        Routes.lookupForm,
        arguments: {'type': LookupType.expenseType},
      ),
      itemBuilder: (context, item, cubit) => LookupTile(
        name: item.name ?? '',
        subtitle: null,

        onEdit: () async {
          final saved = await Navigator.pushNamed(
            context,
            Routes.lookupForm,
            arguments: {
              'type': LookupType.expenseType,
              'item': LookupData(
                id: item.id!,
                nameAr: item.nameAr,
                nameEn: item.nameEn,
              ),
            },
          );
          if (saved == true) cubit.getAll();
        },
        onDelete: () => cubit.delete(item),
      ),
    );
  }
}
