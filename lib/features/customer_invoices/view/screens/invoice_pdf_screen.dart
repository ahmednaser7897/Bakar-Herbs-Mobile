import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:bakar_herbs/core/app_colors.dart';
import 'package:bakar_herbs/features/componnents/custom_app_bar.dart';
import 'package:bakar_herbs/features/componnents/loading_widget.dart';
import 'package:bakar_herbs/features/customer_invoices/data/invoice_pdf.dart';
import 'package:bakar_herbs/features/customer_invoices/data/models/customer_invoice_model.dart';
import 'package:bakar_herbs/features/settings/data/models/shop_setting_model.dart';

// Shows the page exactly as it prints, with the print and share buttons under it
class InvoicePdfScreen extends StatelessWidget {
  final CustomerInvoiceModel invoice;
  final ShopSettingModel shop;
  const InvoicePdfScreen({
    super.key,
    required this.invoice,
    required this.shop,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Customer invoice'.tr()),
      body: PdfPreview(
        build: (format) => InvoicePdf.create(invoice, shop),
        pdfFileName: InvoicePdf.fileName(invoice),
        canChangePageFormat: false,
        canChangeOrientation: false,
        canDebug: false,
        loadingWidget: const LoaderWidget(size: 40),
        actionBarTheme: const PdfActionBarTheme(
          backgroundColor: AppColors.primary,
          iconColor: AppColors.white,
        ),
      ),
    );
  }
}
