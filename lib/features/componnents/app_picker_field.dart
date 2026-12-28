import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/constants.dart';
import 'package:bakar_herbs/core/cubits/load_cubit.dart';
import 'package:bakar_herbs/core/extensions.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/loading_widget.dart';
import 'package:bakar_herbs/features/componnents/search_bar.dart';

class PickerItem {
  final int id;
  final String title;
  final String? subtitle;
  final dynamic data;
  const PickerItem({
    required this.id,
    required this.title,
    this.subtitle,
    this.data,
  });
}

typedef PickerLoader =
    ApiResult<List<PickerItem>> Function(Map<String, dynamic> query);

// A field that opens a list with a search, for anything that lives on the
// server: category, supplier, product, worker...
class AppPickerField extends StatefulWidget {
  final String label;
  final String? value;
  final PickerLoader loader;
  final ValueChanged<PickerItem?> onChanged;
  final bool isRequired;
  final Future<dynamic> Function(BuildContext context)? onAdd;
  const AppPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.loader,
    required this.onChanged,
    this.isRequired = false,
    this.onAdd,
  });

  @override
  State<AppPickerField> createState() => _AppPickerFieldState();
}

class _AppPickerFieldState extends State<AppPickerField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.value,
  );

  @override
  void didUpdateWidget(AppPickerField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      final text = widget.value ?? '';
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.text = text;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: _controller,
      hint: widget.label,
      readOnly: true,
      validator: (value) => widget.isRequired && (value ?? '').isEmpty
          ? 'This field is required'.tr()
          : null,
      suffixIcon: !widget.isRequired && (widget.value ?? '').isNotEmpty
          ? GestureDetector(
              onTap: () => widget.onChanged(null),
              child: const Icon(Icons.close_rounded, color: AppColors.grey),
            )
          : const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.primary,
            ),
      onTap: () async {
        final item = await showPickerSheet(
          context: context,
          title: widget.label,
          loader: widget.loader,
          onAdd: widget.onAdd,
        );
        if (item != null) widget.onChanged(item);
      },
    );
  }
}

Future<PickerItem?> showPickerSheet({
  required BuildContext context,
  required String title,
  required PickerLoader loader,
  Future<dynamic> Function(BuildContext context)? onAdd,
}) {
  FocusScope.of(context).unfocus();
  return showModalBottomSheet<PickerItem>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.backGround,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) =>
        _PickerSheet(title: title, loader: loader, onAdd: onAdd),
  );
}

class _PickerSheet extends StatefulWidget {
  final String title;
  final PickerLoader loader;
  final Future<dynamic> Function(BuildContext context)? onAdd;
  const _PickerSheet({required this.title, required this.loader, this.onAdd});

  @override
  State<_PickerSheet> createState() => _PickerSheetState();
}

class _PickerSheetState extends State<_PickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _timer;
  late final LoadCubit<List<PickerItem>> _cubit = LoadCubit(
    () => widget.loader({
      'pageIndex': 1,
      'pageSize': Constants.pageSize * 2,
      if (_searchController.text.trim().isNotEmpty)
        'search': _searchController.text.trim(),
    }),
  )..load();

  @override
  void dispose() {
    _timer?.cancel();
    _searchController.dispose();
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: 70.h,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 10, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: AppTextStyle.smallHeadline,
                    ),
                  ),
                  if (widget.onAdd != null)
                    TextButton.icon(
                      icon: const Icon(Icons.add_rounded, size: 20),
                      label: Text(
                        'Add new'.tr(),
                        style: AppTextStyle.body.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () async {
                        if (await widget.onAdd!(context) == true) _cubit.load();
                      },
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 10, 15, 6),
              child: AppSearchBar(
                controller: _searchController,
                onChange: (text) {
                  _timer?.cancel();
                  _timer = Timer(
                    const Duration(milliseconds: 300),
                    _cubit.load,
                  );
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<LoadCubit<List<PickerItem>>, LoadState>(
                bloc: _cubit,
                builder: (context, state) {
                  if (state is LoadLoading || state is LoadInitState) {
                    return const Center(child: LoaderWidget(size: 32));
                  }
                  final items = _cubit.data ?? [];
                  if (state is LoadError || items.isEmpty) {
                    return Center(
                      child: Text(
                        state is LoadError
                            ? state.error
                            : 'No results found'.tr(),
                        style: AppTextStyle.body,
                      ),
                    );
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(15, 4, 15, 20),
                    itemCount: items.length,
                    separatorBuilder: (_, _) =>
                        const Divider(height: 1, color: AppColors.borderColor),
                    itemBuilder: (context, index) => ListTile(
                      title: Text(
                        items[index].title,
                        style: AppTextStyle.subTitle,
                      ),
                      subtitle: items[index].subtitle == null
                          ? null
                          : Text(
                              items[index].subtitle!,
                              style: AppTextStyle.subBody,
                            ),
                      onTap: () => Navigator.pop(context, items[index]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
