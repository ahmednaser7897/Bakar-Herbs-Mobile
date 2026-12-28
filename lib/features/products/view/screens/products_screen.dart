import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/features/lookups/data/models/category_model.dart';
import 'package:bakar_herbs/features/lookups/data/repository/lookups_repository.dart';
import 'package:bakar_herbs/features/products/controller/products_cubit.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';
import 'package:bakar_herbs/features/products/view/widgets/product_card.dart';

// The tab of the main screen. With filters it is a screen of its own.
class ProductsScreen extends StatelessWidget {
  final Map<String, dynamic>? filters;
  const ProductsScreen({super.key, this.filters});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<ProductsCubit>()
            ..filters = {
              ...filters ?? const {'isActive': true},
            }
            ..getAll(),
        ),
        BlocProvider(
          create: (context) => LoadCubit<List<CategoryModel>>(
            () => getIt<LookupsRepository>().getCategories({}),
          )..load(),
        ),
      ],
      child: Builder(
        builder: (context) {
          final list = AppListView<ProductsCubit, ProductModel>(
            searchHint: 'Search by name or barcode'.tr(),
            emptyTitle: 'No products here yet'.tr(),
            header: (cubit) => _Filters(cubit: cubit),
            // The categories failed with the products, so they are asked again
            onRetry: context.read<LoadCubit<List<CategoryModel>>>().load,
            itemBuilder: (context, product, cubit) => ProductCard(
              product: product,
              onTap: () async {
                await Navigator.pushNamed(
                  context,
                  Routes.productDetails,
                  arguments: product.id,
                );
                cubit.getAll();
              },
            ),
          );
          final addButton = AppBarButton(
            icon: Icons.add_rounded,
            onTap: () async {
              final cubit = ProductsCubit.get(context);
              final saved = await Navigator.pushNamed(
                context,
                Routes.productForm,
              );
              if (saved == true) cubit.getAll();
            },
          );
          if (filters != null) {
            return Scaffold(
              appBar: CustomAppBar(
                title: 'Products'.tr(),
                actions: [addButton],
              ),
              body: list,
            );
          }
          return Column(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(15, 10, 5, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Products'.tr(),
                        style: AppTextStyle.subHeadline,
                      ),
                    ),
                    addButton,
                  ],
                ),
              ),
              Expanded(child: list),
            ],
          );
        },
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  final ProductsCubit cubit;
  const _Filters({required this.cubit});

  @override
  Widget build(BuildContext context) {
    final review = cubit.filters['priceReviewNeeded'] == true;
    final status = review
        ? 'Cost went up'
        : cubit.filters['isActive'] == false
        ? 'Stopped'
        : 'For sale';
    return Column(
      children: [
        const SizedBox(height: 6),
        ChoiceChips<String>(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          items: const ['For sale', 'Cost went up', 'Stopped'],
          value: status,
          title: (item) => item.tr(),
          onChanged: (item) {
            cubit.filters = {
              ...cubit.filters,
              'isActive': item != 'Stopped',
              'priceReviewNeeded': item == 'Cost went up',
            }..removeWhere((key, x) => key == 'priceReviewNeeded' && !x);
            cubit.getAll();
          },
        ),
        BlocBuilder<LoadCubit<List<CategoryModel>>, LoadState>(
          builder: (context, state) {
            final categories =
                context.read<LoadCubit<List<CategoryModel>>>().data ?? [];
            if (categories.isEmpty) return const SizedBox();
            return Padding(
              padding: const EdgeInsets.only(top: 8),
              child: ChoiceChips<int>(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                items: [0, for (final x in categories) x.id!],
                value: cubit.filters['categoryId'] ?? 0,
                title: (id) => id == 0
                    ? 'All categories'.tr()
                    : categories.firstWhere((x) => x.id == id).name ?? '',
                onChanged: (id) =>
                    cubit.setFilter('categoryId', id == 0 ? null : id),
              ),
            );
          },
        ),
      ],
    );
  }
}
