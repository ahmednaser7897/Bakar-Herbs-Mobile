import 'package:bakar_herbs/core/app_validation.dart';
import 'package:bakar_herbs/core/helpers/format_helper.dart';
import 'package:bakar_herbs/features/customer_invoices/data/models/customer_invoice_model.dart';
import 'package:bakar_herbs/features/lookups/data/enums/unit_type.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geocoding/geocoding.dart';
import 'package:bakar_herbs/core/helpers/location_helper.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  // The app gets this from its localization delegates
  setUpAll(() => initializeDateFormatting('en'));

  group('FormatHelper', () {
    test('reads Arabic digits, the Arabic decimal mark and commas', () {
      expect(FormatHelper.parse('١٢٫٥'), 12.5);
      expect(FormatHelper.parse('1,200'), 1200);
      expect(FormatHelper.parse(''), null);
      expect(FormatHelper.parse('abc'), null);
    });

    test('writes numbers with no needless zeros', () {
      expect(FormatHelper.number(1200), '1,200');
      expect(FormatHelper.quantity(0.125), '0.125');
      expect(FormatHelper.input(5.0), '5');
      expect(FormatHelper.input(null), '');
    });

    test('writes dates the way the server reads them', () {
      expect(FormatHelper.serverDate(DateTime(2026, 1, 5)), '2026-01-05');
      expect(FormatHelper.date('2026-01-05'), '5/1/2026');
    });
  });

  group('Validations', () {
    test('a price is a number above zero', () {
      expect(Validations.priceValidation('٥'), null);
      expect(Validations.priceValidation('0'), isNotNull);
      expect(Validations.priceValidation(''), isNotNull);
    });

    test('a mobile number is an Egyptian one', () {
      expect(Validations.phoneValidation('01012345678'), null);
      expect(Validations.phoneValidation('0101234'), isNotNull);
    });
  });

  group('Models', () {
    test('a product reads the names of the server', () {
      final product = ProductModel.fromJson({
        'id': 1,
        'name': 'كمون',
        'baseUnitType': 'Weight',
        'retailPrice': 240,
        'packs': [
          {'id': 2, 'unitName': 'شيكارة', 'baseQuantity': 25},
        ],
      });
      expect(product.baseUnitType, UnitType.weight);
      expect(product.retailPrice, 240.0);
      expect(product.packs!.first.baseQuantity, 25.0);
    });

    test('the smallest pack with its own wholesale price comes first', () {
      final product = ProductModel.fromJson({
        'packs': [
          {'id': 3, 'baseQuantity': 120, 'hasOwnWholesalePrice': true},
          {'id': 2, 'baseQuantity': 12, 'hasOwnWholesalePrice': true},
          {'id': 1, 'baseQuantity': 6, 'hasOwnWholesalePrice': false},
        ],
      });
      expect(product.wholesalePacks.map((x) => x.id), [2, 3]);
    });

    // The server reads a missing value as its default, but refuses a null
    test('a request leaves out what is empty', () {
      final json = CustomerLineRequest(productId: 1, amount: 20).toJson();
      expect(json, {'productId': 1, 'amount': 20.0});
    });
  });

  // Tests have no native side, exactly like a copy installed before geolocator
  test('a missing location plugin is explained, not hidden', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final result = await LocationHelper.current();
    expect(
      result.fold((reason) => reason, (_) => ''),
      'Stop the app and install it again to use the location',
    );
  });

  test('a place gives its name without repeating, and the city and area', () {
    final place = PlaceInfo.fromPlacemark(
      const Placemark(
        thoroughfare: 'شارع التحرير',
        subLocality: 'الدقي',
        locality: '',
        subAdministrativeArea: 'الجيزة',
        administrativeArea: 'الجيزة',
      ),
    );
    expect(place.name, 'شارع التحرير، الدقي، الجيزة');
    expect(place.city, 'الجيزة');
    expect(place.area, 'الدقي');
    expect(PlaceInfo.fromPlacemark(const Placemark()).name, isNull);
    expect(
      PlaceInfo.fromPlacemark(
        const Placemark(thoroughfare: 'طريق بدون اسم', locality: 'المناوات'),
      ).name,
      'المناوات',
    );
  });
}
