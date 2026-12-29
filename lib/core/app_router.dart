import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakar_herbs/features/auth/view/screens/change_password_screen.dart';
import 'package:bakar_herbs/features/auth/view/screens/forget_password_screen.dart';
import 'package:bakar_herbs/features/auth/view/screens/login_screen.dart';
import 'package:bakar_herbs/features/auth/view/screens/otp_verification_screen.dart';
import 'package:bakar_herbs/features/auth/view/screens/reset_password_screen.dart';
import 'package:bakar_herbs/features/customer_invoices/view/screens/customer_invoice_details_screen.dart';
import 'package:bakar_herbs/features/customer_invoices/view/screens/customer_invoice_form_screen.dart';
import 'package:bakar_herbs/features/customer_invoices/view/screens/customer_invoices_screen.dart';
import 'package:bakar_herbs/features/daily_sales/view/screens/daily_sale_form_screen.dart';
import 'package:bakar_herbs/features/daily_sales/view/screens/daily_sales_screen.dart';
import 'package:bakar_herbs/features/expenses/data/models/expense_model.dart';
import 'package:bakar_herbs/features/expenses/data/models/owner_withdrawal_model.dart';
import 'package:bakar_herbs/features/expenses/data/models/worker_advance_model.dart';
import 'package:bakar_herbs/features/expenses/data/models/worker_model.dart';
import 'package:bakar_herbs/features/expenses/view/screens/advance_form_screen.dart';
import 'package:bakar_herbs/features/expenses/view/screens/advances_screen.dart';
import 'package:bakar_herbs/features/expenses/view/screens/expense_form_screen.dart';
import 'package:bakar_herbs/features/expenses/view/screens/expenses_screen.dart';
import 'package:bakar_herbs/features/expenses/view/screens/withdrawal_form_screen.dart';
import 'package:bakar_herbs/features/expenses/view/screens/withdrawals_screen.dart';
import 'package:bakar_herbs/features/expenses/view/screens/worker_form_screen.dart';
import 'package:bakar_herbs/features/expenses/view/screens/workers_screen.dart';
import 'package:bakar_herbs/features/lookups/view/screens/lookup_form_screen.dart';
import 'package:bakar_herbs/features/lookups/view/screens/lookups_screens.dart';
import 'package:bakar_herbs/features/main_screen/view/screens/main_screen.dart';
import 'package:bakar_herbs/features/more/view/screens/profile_screen.dart';
import 'package:bakar_herbs/features/offers/data/models/offer_model.dart';
import 'package:bakar_herbs/features/offers/view/screens/offer_form_screen.dart';
import 'package:bakar_herbs/features/offers/view/screens/offers_screen.dart';
import 'package:bakar_herbs/features/products/data/models/product_model.dart';
import 'package:bakar_herbs/features/products/view/screens/product_details_screen.dart';
import 'package:bakar_herbs/features/products/view/screens/product_form_screen.dart';
import 'package:bakar_herbs/features/products/view/screens/products_screen.dart';
import 'package:bakar_herbs/features/purchases/view/screens/purchase_invoice_details_screen.dart';
import 'package:bakar_herbs/features/purchases/view/screens/purchase_invoice_form_screen.dart';
import 'package:bakar_herbs/features/purchases/view/screens/purchase_return_details_screen.dart';
import 'package:bakar_herbs/features/purchases/view/screens/purchase_return_form_screen.dart';
import 'package:bakar_herbs/features/purchases/view/screens/purchases_screen.dart';
import 'package:bakar_herbs/features/reports/view/screens/expiring_screen.dart';
import 'package:bakar_herbs/features/reports/view/screens/reports_screen.dart';
import 'package:bakar_herbs/features/settings/view/screens/shop_setting_screen.dart';
import 'package:bakar_herbs/features/addresses/view/screens/address_form_screen.dart';
import 'package:bakar_herbs/features/addresses/view/screens/map_picker_screen.dart';
import 'package:bakar_herbs/features/addresses/view/screens/addresses_screen.dart';
import 'package:bakar_herbs/features/more/view/screens/my_account_screen.dart';
import 'package:bakar_herbs/features/settings/view/screens/user_details_screen.dart';
import 'package:bakar_herbs/features/settings/view/screens/user_form_screen.dart';
import 'package:bakar_herbs/features/settings/view/screens/users_screen.dart';
import 'package:bakar_herbs/features/shortages/data/models/shortage_model.dart';
import 'package:bakar_herbs/features/shortages/view/screens/shortage_form_screen.dart';
import 'package:bakar_herbs/features/shortages/view/screens/shortages_screen.dart';
import 'package:bakar_herbs/features/splash/view/screens/splash_screen.dart';
import 'package:bakar_herbs/features/suppliers/data/models/supplier_model.dart';
import 'package:bakar_herbs/features/suppliers/view/screens/payment_form_screen.dart';
import 'package:bakar_herbs/features/suppliers/view/screens/supplier_details_screen.dart';
import 'package:bakar_herbs/features/suppliers/view/screens/supplier_form_screen.dart';

import 'helpers/fade_page_route.dart';

class Routes {
  static const String splash = "/";
  static const String loginScreen = "/loginScreen";
  static const String forgetPasswordScreen = "/forgetPasswordScreen";
  static const String otpVerificationScreen = "/otpVerificationScreen";
  static const String resetPasswordScreen = "/resetPasswordScreen";
  static const String changePasswordScreen = "/changePasswordScreen";
  static const String mainScreen = "/mainScreen";
  static const String products = "/products";
  static const String productDetails = "/products/details";
  static const String productForm = "/products/form";
  static const String suppliers = "/suppliers";
  static const String supplierDetails = "/suppliers/details";
  static const String supplierForm = "/suppliers/form";
  static const String paymentForm = "/suppliers/payment";
  static const String purchaseInvoices = "/purchases";
  static const String purchaseInvoiceDetails = "/purchases/details";
  static const String purchaseInvoiceForm = "/purchases/form";
  static const String purchaseReturnForm = "/purchases/returnForm";
  static const String purchaseReturnDetails = "/purchases/return";
  static const String dailySales = "/dailySales";
  static const String dailySaleForm = "/dailySales/form";
  static const String expenses = "/expenses";
  static const String expenseForm = "/expenses/form";
  static const String workers = "/workers";
  static const String workerForm = "/workers/form";
  static const String advances = "/advances";
  static const String advanceForm = "/advances/form";
  static const String withdrawals = "/withdrawals";
  static const String withdrawalForm = "/withdrawals/form";
  static const String offers = "/offers";
  static const String offerForm = "/offers/form";
  static const String customerInvoices = "/customerInvoices";
  static const String customerInvoiceForm = "/customerInvoices/form";
  static const String customerInvoiceDetails = "/customerInvoices/details";
  static const String shortages = "/shortages";
  static const String shortageForm = "/shortages/form";
  static const String reports = "/reports";
  static const String expiring = "/reports/expiring";
  static const String categories = "/categories";
  static const String brands = "/brands";
  static const String units = "/units";
  static const String expenseTypes = "/expenseTypes";
  static const String lookupForm = "/lookups/form";
  static const String shopSetting = "/settings/shop";
  static const String users = "/settings/users";
  static const String userForm = "/settings/users/form";
  static const String userDetails = "/settings/users/details";
  static const String profile = "/profile";
  static const String profileForm = "/profile/form";
  static const String addresses = "/addresses";
  static const String addressForm = "/addresses/form";
  static const String mapPicker = "/addresses/map";
}

class AppRouter {
  static Route<dynamic> generatedRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    // The screens that take several values get them by name
    final map = arguments is Map<String, dynamic>
        ? arguments
        : const <String, dynamic>{};
    MaterialPageRoute<dynamic> page(Widget screen) =>
        MaterialPageRoute(builder: (_) => screen, settings: settings);

    switch (settings.name) {
      case Routes.splash:
        return page(const SplashScreen());
      case Routes.loginScreen:
        return FadePageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      case Routes.forgetPasswordScreen:
        return page(const ForgetPasswordScreen());
      case Routes.otpVerificationScreen:
        return page(OtpVerificationScreen(phone: arguments as String));
      case Routes.resetPasswordScreen:
        return page(
          ResetPasswordScreen(phone: map['phone'], code: map['code']),
        );
      case Routes.changePasswordScreen:
        return page(const ChangePasswordScreen());
      case Routes.mainScreen:
        return FadePageRoute(
          builder: (_) => const MainScreen(),
          settings: settings,
        );
      case Routes.products:
        return page(ProductsScreen(filters: map));
      case Routes.productDetails:
        return page(ProductDetailsScreen(id: arguments as int));
      case Routes.productForm:
        return page(ProductFormScreen(product: arguments as ProductModel?));
      case Routes.suppliers:
        return page(const SuppliersScreen());
      case Routes.supplierDetails:
        return page(SupplierDetailsScreen(id: arguments as int));
      case Routes.supplierForm:
        return page(SupplierFormScreen(supplier: arguments as SupplierModel?));
      case Routes.paymentForm:
        return page(
          PaymentFormScreen(
            payment: map['payment'],
            supplierId: map['supplierId'],
            supplierName: map['supplierName'],
            purchaseInvoiceId: map['purchaseInvoiceId'],
            purchaseInvoiceDate: map['purchaseInvoiceDate'],
            remaining: map['remaining'],
          ),
        );
      case Routes.purchaseInvoices:
        return page(const PurchaseInvoicesScreen());
      case Routes.purchaseInvoiceDetails:
        return page(PurchaseInvoiceDetailsScreen(id: arguments as int));
      case Routes.purchaseInvoiceForm:
        return page(
          PurchaseInvoiceFormScreen(
            invoice: map['invoice'],
            supplierId: map['supplierId'],
            supplierName: map['supplierName'],
          ),
        );
      case Routes.purchaseReturnForm:
        return page(
          PurchaseReturnFormScreen(
            invoice: map['invoice'],
            supplierId: map['supplierId'],
            supplierName: map['supplierName'],
          ),
        );
      case Routes.purchaseReturnDetails:
        return page(PurchaseReturnDetailsScreen(id: arguments as int));
      case Routes.dailySales:
        return page(const DailySalesScreen());
      case Routes.dailySaleForm:
        return page(DailySaleFormScreen(date: arguments as String?));
      case Routes.expenses:
        return page(const ExpensesScreen());
      case Routes.expenseForm:
        return page(ExpenseFormScreen(expense: arguments as ExpenseModel?));
      case Routes.workers:
        return page(const WorkersScreen());
      case Routes.workerForm:
        return page(WorkerFormScreen(worker: arguments as WorkerModel?));
      case Routes.advances:
        return page(const AdvancesScreen());
      case Routes.advanceForm:
        return page(AdvanceFormScreen(item: arguments as WorkerAdvanceModel?));
      case Routes.withdrawals:
        return page(const WithdrawalsScreen());
      case Routes.withdrawalForm:
        return page(
          WithdrawalFormScreen(item: arguments as OwnerWithdrawalModel?),
        );
      case Routes.offers:
        return page(const OffersScreen());
      case Routes.offerForm:
        return page(OfferFormScreen(offer: arguments as OfferModel?));
      case Routes.customerInvoices:
        return page(const CustomerInvoicesScreen());
      case Routes.customerInvoiceForm:
        return page(const CustomerInvoiceFormScreen());
      case Routes.customerInvoiceDetails:
        return page(CustomerInvoiceDetailsScreen(id: arguments as int));
      case Routes.shortages:
        return page(const ShortagesScreen());
      case Routes.shortageForm:
        return page(ShortageFormScreen(shortage: arguments as ShortageModel?));
      case Routes.reports:
        return page(const ReportsScreen());
      case Routes.expiring:
        return page(const ExpiringScreen());
      case Routes.categories:
        return page(const CategoriesScreen());
      case Routes.brands:
        return page(const BrandsScreen());
      case Routes.units:
        return page(const UnitsScreen());
      case Routes.expenseTypes:
        return page(const ExpenseTypesScreen());
      case Routes.lookupForm:
        return page(LookupFormScreen(type: map['type'], item: map['item']));
      case Routes.shopSetting:
        return page(const ShopSettingScreen());
      case Routes.users:
        return page(const UsersScreen());
      case Routes.userForm:
        return page(const UserFormScreen());
      case Routes.profile:
        return page(const MyAccountScreen());
      case Routes.profileForm:
        return page(ProfileScreen(user: map['user']));
      case Routes.userDetails:
        return page(UserDetailsScreen(user: map['user']));
      case Routes.addresses:
        return page(const AddressesScreen());
      case Routes.addressForm:
        return page(AddressFormScreen(address: map['address']));
      case Routes.mapPicker:
        return page(MapPickerScreen(initial: map['initial']));
      default:
        return page(
          Scaffold(body: Center(child: Text('This page does not exist'.tr()))),
        );
    }
  }
}
