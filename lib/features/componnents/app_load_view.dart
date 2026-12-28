import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/features/componnents/app_shimmers.dart';
import 'package:bakar_herbs/features/componnents/screen_builder/screen_builder.dart';

// Loads one thing and shows it, with loading, error and pull to refresh.
// "reload" in the builder asks for it again after a change.
class AppLoadView<T> extends StatelessWidget {
  final ApiResult<T> Function() request;
  final Widget Function(BuildContext context, T data, VoidCallback reload)
  builder;
  final EdgeInsetsGeometry padding;
  const AppLoadView({
    super.key,
    required this.request,
    required this.builder,
    this.padding = const EdgeInsets.all(15),
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoadCubit<T>(request)..load(),
      child: BlocBuilder<LoadCubit<T>, LoadState>(
        builder: (context, state) {
          final cubit = context.read<LoadCubit<T>>();
          return CustomApiBuilderView(
            isLoading: state is LoadLoading || state is LoadInitState,
            isError: state is LoadError || cubit.data == null,
            errorMessage: state is LoadError ? state.error : null,
            onRetry: cubit.load,
            loadingWidget: Padding(
              padding: const EdgeInsets.all(15),
              child: AppShimmer.verticalList(),
            ),
            contentBuilder: () => RefreshIndicator(
              color: AppColors.primary,
              onRefresh: cubit.load,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: padding,
                child: builder(context, cubit.data as T, cubit.load),
              ),
            ),
          );
        },
      ),
    );
  }
}
