import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';
import 'package:printing/printing.dart';
import 'package:bakar_herbs/core/app_assets.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/data/storage/local/app_prefs.dart';
import 'package:bakar_herbs/core/di/di.dart';
import 'package:bakar_herbs/features/settings/data/models/shop_setting_model.dart';
import 'package:bakar_herbs/core/constants.dart';

import 'models/customer_invoice_model.dart';

// The A4 paper of a customer invoice
class InvoicePdf {
  static const PdfColor _green = PdfColor.fromInt(0xFF2F5241);
  static const PdfColor _line = PdfColor.fromInt(0xFFEBE2D3);
  static const PdfColor _cream = PdfColor.fromInt(0xFFFAF6EF);
  static const PdfColor _grey = PdfColor.fromInt(0xFF6F675B);

  static String fileName(CustomerInvoiceModel invoice) =>
      'invoice-${invoice.invoiceNumber}.pdf';

  static Future<void> share(
    CustomerInvoiceModel invoice,
    ShopSettingModel shop,
  ) async {
    await Printing.sharePdf(
      bytes: await create(invoice, shop),
      filename: fileName(invoice),
    );
  }

  static Future<Uint8List> create(
    CustomerInvoiceModel invoice,
    ShopSettingModel shop,
  ) async {
    const fonts = 'assets/fonts/IBMPlexSansArabic/IBMPlexSansArabic';
    final isArabic = getIt<AppPreferences>().lang == Constants.arLanguage;
    final logo = MemoryImage(
      (await rootBundle.load(AppAssets.logoName)).buffer.asUint8List(),
    );
    final document = Document(
      theme: ThemeData.withFont(
        base: Font.ttf(await rootBundle.load('$fonts-Regular.ttf')),
        bold: Font.ttf(await rootBundle.load('$fonts-Bold.ttf')),
      ),
    );
    document.addPage(
      MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const EdgeInsets.all(36),
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        footer: (context) => Column(
          children: [
            Divider(color: _line),
            Text(
              'Thank you for your visit'.tr(),
              style: const TextStyle(color: _grey, fontSize: 11),
            ),
            if (context.pagesCount > 1)
              Text(
                '${context.pageNumber} / ${context.pagesCount}',
                style: const TextStyle(color: _grey, fontSize: 9),
              ),
          ],
        ),
        build: (context) => [
          _header(invoice, shop, logo),
          SizedBox(height: 20),
          _table(invoice, isArabic),
          SizedBox(height: 16),
          _totals(invoice),
        ],
      ),
    );
    return document.save();
  }

  static Widget _header(
    CustomerInvoiceModel invoice,
    ShopSettingModel shop,
    ImageProvider logo,
  ) {
    const grey = TextStyle(color: _grey, fontSize: 11);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(logo, height: 80),
        SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                shop.shopName ?? '',
                style: const TextStyle(
                  fontSize: 20,
                  color: _green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if ((shop.phone ?? '').isNotEmpty) Text(shop.phone!, style: grey),
              if ((shop.address ?? '').isNotEmpty)
                Text(shop.address!, style: grey),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${'Invoice number'.tr()} ${invoice.invoiceNumber}',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            Text(FormatHelper.date(invoice.invoiceDate), style: grey),
            if ((invoice.customerName ?? '').isNotEmpty)
              Text(
                '${'Customer'.tr()}: ${invoice.customerName}',
                style: const TextStyle(fontSize: 12),
              ),
          ],
        ),
      ],
    );
  }

  static Widget _table(CustomerInvoiceModel invoice, bool isArabic) {
    // The package draws the columns from the left, so Arabic gets them reversed
    List<T> ordered<T>(List<T> cells) =>
        isArabic ? cells.reversed.toList() : cells;
    const widths = [
      FlexColumnWidth(.6),
      FlexColumnWidth(3.4),
      FlexColumnWidth(1.6),
      FlexColumnWidth(1.4),
      FlexColumnWidth(1.6),
    ];
    Widget cell(String text, {bool isHeader = false, bool isBold = false}) =>
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11,
              color: isHeader ? PdfColors.white : PdfColors.black,
              fontWeight: isHeader || isBold
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        );
    return Table(
      columnWidths: ordered(widths).asMap(),
      border: const TableBorder(
        bottom: BorderSide(color: _line),
        horizontalInside: BorderSide(color: _line),
      ),
      children: [
        TableRow(
          repeat: true,
          decoration: const BoxDecoration(color: _green),
          children: ordered([
            cell('#', isHeader: true),
            cell('Product'.tr(), isHeader: true),
            cell('Quantity'.tr(), isHeader: true),
            cell('Price'.tr(), isHeader: true),
            cell('Total'.tr(), isHeader: true),
          ]),
        ),
        for (final (index, line) in (invoice.items ?? []).indexed)
          TableRow(
            decoration: BoxDecoration(color: index.isOdd ? _cream : null),
            children: ordered([
              cell('${index + 1}'),
              cell(line.itemName ?? ''),
              cell('${FormatHelper.quantity(line.quantity)} ${line.unitName}'),
              cell(FormatHelper.number(line.unitPrice)),
              cell(FormatHelper.number(line.lineTotal), isBold: true),
            ]),
          ),
      ],
    );
  }

  static Widget _totals(CustomerInvoiceModel invoice) {
    Widget line(String label, double? value, {bool isTotal = false}) {
      final style = TextStyle(
        fontSize: isTotal ? 15 : 11,
        color: isTotal ? _green : PdfColors.black,
        fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
      );
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            Expanded(child: Text(label, style: style)),
            Text(FormatHelper.money(value), style: style),
          ],
        ),
      );
    }

    return Row(
      children: [
        Spacer(),
        SizedBox(
          width: 210,
          child: Column(
            children: [
              if ((invoice.discountAmount ?? 0) > 0) ...[
                line('Before the discount'.tr(), invoice.subtotal),
                line('Discount'.tr(), invoice.discountAmount),
                Divider(color: _line),
              ],
              line('Total'.tr(), invoice.total, isTotal: true),
            ],
          ),
        ),
      ],
    );
  }
}
