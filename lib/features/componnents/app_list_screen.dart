import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/cubits/list_cubit.dart';
import 'package:bakar_herbs/features/componnents/app_shimmers.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/icon_button.dart';
import 'package:bakar_herbs/features/componnents/loading_widget.dart';
import 'package:bakar_herbs/features/componnents/screen_builder/screen_builder.dart';
import 'package:bakar_herbs/features/componnents/search_bar.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';

// The body of a list: search, filters, pages, pull to refresh, and its
// loading, error and empty states. It needs the cubit C above it.
class AppListView<C extends ListCubit<T>, T> extends StatefulWidget {
  final Widget Function(BuildContext context, T item, C cubit) itemBuilder;
  final bool hasSearch;
  final String? searchHint;
  final Widget Function(C cubit)? header;
  final VoidCallback? onRetry;
  final String? emptyTitle;
  final String? emptyDescription;
  final EdgeInsetsGeometry padding;
  const AppListView({
    super.key,
    required this.itemBuilder,
    this.hasSearch = true,
    this.searchHint,
    this.header,
    this.onRetry,
    this.emptyTitle,
    this.emptyDescription,
    this.padding = const EdgeInsets.fromLTRB(15, 8, 15, 90),
  });

  @override
  State<AppListView<C, T>> createState() => _AppListViewState<C, T>();
}

class _AppListViewState<C extends ListCubit<T>, T>
    extends State<AppListView<C, T>> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  Timer? _searchTimer;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.extentAfter < 300) {
        context.read<C>().getAll(loadMore: true);
      }
    });
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Waits until the typing stops, instead of a request for every letter
  void _onSearch(String text) {
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 350), () {
      if (mounted) context.read<C>().onSearch(text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<C, ListState>(
      listener: (context, state) {
        if (state is ListActionSuccess) {
          CustomToast.show(message: state.message);
        } else if (state is ListActionError) {
          CustomToast.show(message: state.error, type: ToastType.error);
        }
      },
      builder: (context, state) {
        final cubit = context.read<C>();
        return Column(
          children: [
            if (widget.hasSearch)
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 4),
                child: AppSearchBar(
                  controller: _searchController,
                  hint: widget.searchHint,
                  onChange: _onSearch,
                ),
              ),
            if (widget.header != null) widget.header!(cubit),
            Expanded(
              child: CustomApiBuilderView(
                isLoading:
                    (state is ListLoading || state is ListInitState) &&
                    cubit.items.isEmpty,
                isError: state is ListError,
                isEmpty: cubit.items.isEmpty,
                errorMessage: state is ListError ? state.error : null,
                emptyTitle: widget.emptyTitle,
                emptyDescription: widget.emptyDescription,
                onRetry: () {
                  cubit.getAll();
                  widget.onRetry?.call();
                },
                loadingWidget: Padding(
                  padding: const EdgeInsets.all(15),
                  child: AppShimmer.verticalList(),
                ),
                contentBuilder: () => RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: cubit.getAll,
                  child: ListView.builder(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: widget.padding,
                    itemCount: cubit.items.length + 1,
                    itemBuilder: (context, index) {
                      if (index < cubit.items.length) {
                        return widget.itemBuilder(
                          context,
                          cubit.items[index],
                          cubit,
                        );
                      }
                      return state is PaginationLoading
                          ? const Padding(
                              padding: EdgeInsets.all(12),
                              child: Center(child: LoaderWidget(size: 28)),
                            )
                          : const SizedBox();
                    },
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// A whole screen around AppListView, with its app bar and "add" button
class AppListScreen<C extends ListCubit<T>, T> extends StatelessWidget {
  final String title;
  final C Function() create;
  final Widget Function(BuildContext context, T item, C cubit) itemBuilder;
  final Future<dynamic> Function(BuildContext context)? onAdd;
  final String? addText;
  final bool hasSearch;
  final String? searchHint;
  final Widget Function(C cubit)? header;
  final String? emptyTitle;
  final String? emptyDescription;
  final List<Widget> Function(C cubit)? actions;
  const AppListScreen({
    super.key,
    required this.title,
    required this.create,
    required this.itemBuilder,
    this.onAdd,
    this.addText,
    this.hasSearch = true,
    this.searchHint,
    this.header,
    this.emptyTitle,
    this.emptyDescription,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => create()..getAll(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<C>();
          return Scaffold(
            appBar: CustomAppBar(title: title, actions: actions?.call(cubit)),
            floatingActionButton: onAdd == null
                ? null
                : FloatingActionButton.extended(
                    heroTag: null,
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    icon: const Icon(Icons.add_rounded),
                    label: Text(
                      addText ?? 'Add'.tr(),
                      style: AppTextStyle.subTitle.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                    onPressed: () async {
                      if (await onAdd!(context) == true) cubit.getAll();
                    },
                  ),
            body: AppListView<C, T>(
              itemBuilder: itemBuilder,
              hasSearch: hasSearch,
              searchHint: searchHint,
              header: header,
              emptyTitle: emptyTitle,
              emptyDescription: emptyDescription,
            ),
          );
        },
      ),
    );
  }
}

// A square icon button for the app bar
class AppBarButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  const AppBarButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 10),
      child: Center(
        child: AppIcon(
          icon: Icon(icon, size: 18, color: color),
          onTap: onTap,
        ),
      ),
    );
  }
}
