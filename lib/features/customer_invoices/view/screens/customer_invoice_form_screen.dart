import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/pickers.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_number_field.dart';
import 'package:bakar_herbs/features/componnents/app_picker_field.dart';
import 'package:bakar_herbs/features/componnents/app_save_button.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/custom_text_field.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/componnents/show_app_toast.dart';
import 'package:bakar_herbs/features/customer_invoices/controller/customer_invoice_form_cubit.dart';
import 'package:bakar_herbs/features/customer_invoices/data/enums/price_type.dart';
import 'package:bakar_herbs/features/customer_invoices/data/models/customer_invoice_model.dart';
import 'package:bakar_herbs/features/customer_invoices/data/repository/customer_invoices_repository.dart';
import 'package:bakar_herbs/features/customer_invoices/view/widgets/invoice_line_sheet.dart';
import 'package:bakar_herbs/features/offers/data/models/offer_model.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';

class CustomerInvoiceFormScreen extends StatelessWidget {
  const CustomerInvoiceFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CustomerInvoiceFormCubit>()..getBundles(),
      child: const _InvoiceFormView(),
    );
  }
}

class _InvoiceFormView extends StatefulWidget {
  const _InvoiceFormView();

  @override
  State<_InvoiceFormView> createState() => _InvoiceFormViewState();
}

class _InvoiceFormViewState extends State<_InvoiceFormView> {
  final _customerController = TextEditingController();
  final _discountController = TextEditingController();
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _customerController.dispose();
    _discountController.dispose();
    super.dispose();
  }

  Future<void> _addProduct() async {
    final cubit = CustomerInvoiceFormCubit.get(context);
    final item = await showPickerSheet(
      context: context,
      title: 'Choose a product'.tr(),
      loader: Pickers.products,
    );
    if (item == null || !mounted) return;
    final line = await showInvoiceLineSheet(
      context: context,
      product: item.data as ProductModel,
    );
    if (line != null) cubit.addLine(line);
  }

  Future<void> _editLine(int index) async {
    final cubit = CustomerInvoiceFormCubit.get(context);
    final draft = cubit.lines[index];
    // A bundle has only its count, changed with + and the remove button
    if (draft.product == null) return;
    final line = await showInvoiceLineSheet(
      context: context,
      product: draft.product!,
      line: draft.request,
    );
    if (line != null) cubit.updateLine(index, line);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = CustomerInvoiceFormCubit.get(context);
    return Scaffold(
      appBar: CustomAppBar(title: 'New customer invoice'.tr()),
      body: BlocConsumer<CustomerInvoiceFormCubit, InvoiceFormState>(
        listener: (context, state) {
          if (state is InvoicePriceError) {
            CustomToast.show(message: state.error, type: ToastType.error);
          }
        },
        builder: (context, state) => Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(15),
                children: [
                  AppCard(
                    color: AppColors.primary,
                    onTap: _addProduct,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.search_rounded,
                          color: AppColors.white,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Search and add a product'.tr(),
                          style: AppTextStyle.title.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (cubit.bundles.isNotEmpty) ...[
                    SectionTitle(title: 'Bundles, tap to add'.tr()),
                    ChoiceChips<OfferModel>(
                      items: cubit.bundles,
                      value: null,
                      title: (x) =>
                          '${x.name} • ${FormatHelper.money(x.offerPrice)}',
                      onChanged: cubit.addBundle,
                    ),
                    const SizedBox(height: 10),
                  ],
                  if (cubit.lines.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 50),
                      child: Column(
                        children: [
                          Icon(
                            Icons.receipt_long_rounded,
                            size: 60,
                            color: AppColors.primary.withValues(alpha: .25),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'The invoice is empty'.tr(),
                            style: AppTextStyle.body,
                          ),
                        ],
                      ),
                    )
                  else ...[
                    SectionTitle(title: 'What the customer took'.tr()),
                    for (final (index, draft) in cubit.lines.indexed)
                      _LineCard(
                        draft: draft,
                        // A line that was just added has no price yet
                        line: cubit.quote?.items?.elementAtOrNull(index),
                        isLoading: state is InvoicePricing,
                        onTap: () => _editLine(index),
                        onRemove: () => cubit.removeLine(index),
                      ),
                    const SizedBox(height: 6),
                    CustomTextField(
                      controller: _customerController,
                      hint: 'Customer name (optional)'.tr(),
                      onChange: (text) => cubit.customerName = text,
                    ),
                    const SizedBox(height: 14),
                    AppNumberField(
                      controller: _discountController,
                      label: 'Discount on the invoice (optional)'.tr(),
                      suffix: 'EGP'.tr(),
                      onChange: (text) {
                        _timer?.cancel();
                        _timer = Timer(
                          const Duration(milliseconds: 400),
                          () =>
                              cubit.setDiscount(FormatHelper.parse(text) ?? 0),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
            if (cubit.lines.isNotEmpty) _footer(cubit, state),
          ],
        ),
      ),
    );
  }

  Widget _footer(CustomerInvoiceFormCubit cubit, InvoiceFormState state) {
    final quote = cubit.quote;
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
      decoration: const BoxDecoration(
        color: AppColors.backGround2,
        border: Border(top: BorderSide(color: AppColors.borderColor)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (quote?.isBelowCost == true)
              NoteBox(
                text: 'The invoice has a price below the cost'.tr(),
                color: AppColors.error,
                icon: Icons.warning_amber_rounded,
              ),
            if ((quote?.discountAmount ?? 0) > 0)
              InfoLine(
                label: 'Before the discount'.tr(),
                value: FormatHelper.money(quote?.subtotal),
              ),
            Row(
              children: [
                Text('Total'.tr(), style: AppTextStyle.title),
                const Spacer(),
                Text(
                  FormatHelper.money(quote?.total),
                  style: AppTextStyle.headline.copyWith(
                    color: state is InvoiceReady
                        ? AppColors.primary
                        : AppColors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            AppSaveButton(
              text: 'Save the invoice'.tr(),
              onSave: () {
                if (!cubit.isReady) {
                  CustomToast.show(
                    message: 'Wait until the price is ready'.tr(),
                    type: ToastType.error,
                  );
                  return null;
                }
                return getIt<CustomerInvoicesRepository>().addCustomerInvoice(
                  cubit.request,
                );
              },
              onSuccess: (response) => Navigator.pushReplacementNamed(
                context,
                Routes.customerInvoiceDetails,
                arguments: response.data,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LineCard extends StatelessWidget {
  final InvoiceLineDraft draft;
  final CustomerLineModel? line;
  final bool isLoading;
  final VoidCallback onTap;
  final VoidCallback onRemove;
  const _LineCard({
    required this.draft,
    required this.line,
    required this.isLoading,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 4, 8),
      child: Opacity(
        opacity: isLoading ? .5 : 1,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    line?.itemName ?? draft.product?.name ?? '',
                    style: AppTextStyle.subTitle.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (line != null)
                    Text(
                      '${FormatHelper.quantity(line!.quantity)} ${line!.unitName} × ${FormatHelper.number(line!.unitPrice)}',
                      style: AppTextStyle.subBody,
                    ),
                  if (line != null && line!.priceType != PriceType.retail)
                    StatusChip(
                      text: line!.priceType?.title ?? '',
                      color: line!.isBelowCost == true
                          ? AppColors.error
                          : AppColors.green,
                    ),
                ],
              ),
            ),
            Text(
              line == null ? '...' : FormatHelper.money(line!.lineTotal),
              style: AppTextStyle.subTitle.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              tooltip: 'Remove'.tr(),
              icon: const Icon(
                Icons.close_rounded,
                size: 20,
                color: AppColors.error,
              ),
              onPressed: onRemove,
            ),
          ],
        ),
      ),
    );
  }
}
