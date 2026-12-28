import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/core/text_style.dart';
import 'package:bakar_herbs/core/app_router.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/componnents/app_card.dart';
import 'package:bakar_herbs/features/componnents/app_list_screen.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/info_widgets.dart';
import 'package:bakar_herbs/features/purchases/controller/purchase_invoices_cubit.dart';
import 'package:bakar_herbs/features/purchases/data/models/purchase_invoice_model.dart';
import 'package:bakar_herbs/features/purchases/view/widgets/purchase_invoice_card.dart';
import 'package:bakar_herbs/features/suppliers/controller/suppliers_cubit.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_model.dart';

// The tab of the main screen: the suppliers and what is owed to them, or the orders
class PurchasesScreen extends StatefulWidget {
  const PurchasesScreen({super.key});

  @override
  State<PurchasesScreen> createState() => _PurchasesScreenState();
}

class _PurchasesScreenState extends State<PurchasesScreen> {
  String _tab = 'Suppliers';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(15, 14, 15, 10),
          child: Text(
            'Suppliers and purchases'.tr(),
            style: AppTextStyle.subHeadline,
          ),
        ),
        ChoiceChips<String>(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          items: const ['Suppliers', 'Orders'],
          value: _tab,
          title: (item) => item.tr(),
          onChanged: (item) => setState(() => _tab = item),
        ),
        Expanded(
          child: _tab == 'Suppliers'
              ? const SuppliersView()
              : const PurchaseInvoicesView(),
        ),
      ],
    );
  }
}

class SuppliersScreen extends StatelessWidget {
  const SuppliersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Suppliers'.tr()),
      body: const SuppliersView(),
    );
  }
}

class PurchaseInvoicesScreen extends StatelessWidget {
  const PurchaseInvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Purchase orders'.tr()),
      body: const PurchaseInvoicesView(),
    );
  }
}

class SuppliersView extends StatelessWidget {
  const SuppliersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SuppliersCubit>()..getAll(),
      child: AppListView<SuppliersCubit, SupplierModel>(
        searchHint: 'Search for a supplier'.tr(),
        emptyTitle: 'No suppliers yet'.tr(),
        header: (cubit) => AddRow(
          text: 'New supplier'.tr(),
          onTap: () async {
            final saved = await Navigator.pushNamed(
              context,
              Routes.supplierForm,
            );
            if (saved == true) cubit.getAll();
          },
        ),
        itemBuilder: (context, supplier, cubit) => AppCard(
          onTap: () async {
            await Navigator.pushNamed(
              context,
              Routes.supplierDetails,
              arguments: supplier.id,
            );
            cubit.getAll();
          },
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.backGround3,
                child: Text(
                  (supplier.name ?? ' ').characters.first,
                  style: AppTextStyle.title.copyWith(color: AppColors.burgundy),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(supplier.name ?? '', style: AppTextStyle.subTitle),
                    if (supplier.phone != null)
                      Text(supplier.phone!, style: AppTextStyle.subBody),
                  ],
                ),
              ),
              RemainingAmount(value: supplier.remaining),
            ],
          ),
        ),
      ),
    );
  }
}

class PurchaseInvoicesView extends StatelessWidget {
  const PurchaseInvoicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PurchaseInvoicesCubit>()..getAll(),
      child: AppListView<PurchaseInvoicesCubit, PurchaseInvoiceModel>(
        searchHint: 'Search by supplier or product'.tr(),
        emptyTitle: 'No purchase orders yet'.tr(),
        header: (cubit) => AddRow(
          text: 'New purchase invoice'.tr(),
          onTap: () async {
            await Navigator.pushNamed(context, Routes.purchaseInvoiceForm);
            cubit.getAll();
          },
        ),
        itemBuilder: (context, invoice, cubit) => PurchaseInvoiceCard(
          invoice: invoice,
          onTap: () async {
            await Navigator.pushNamed(
              context,
              Routes.purchaseInvoiceDetails,
              arguments: invoice.id,
            );
            cubit.getAll();
          },
        ),
      ),
    );
  }
}
