class ApiUrls {
  // The address of the server. Change it without touching the code:
  // flutter run --dart-define=BASE_URL=http://192.168.1.5:5131
  // 10.0.2.2 is how the Android emulator reaches this computer.
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://10.0.2.2:5131',
  );
  static const String baseApiUrl = "$baseUrl/api/";

  // The server saves images as "/uploads/name.jpg"
  static String getImageLink(String? image) {
    if (image == null || image.isEmpty) return '';
    return image.startsWith('http') ? image : "$baseUrl$image";
  }

  //auth
  static const String login = 'Auth/login';
  static const String refreshToken = 'Auth/reFreshToken';
  static const String logout = 'Auth/reVokeToken';
  static const String forgotPassword = 'Auth/forgotPassword';
  static const String verifyOtp = 'Auth/verifyOtp';
  static const String resetPassword = 'Auth/resetPassword';
  static const String changePassword = 'Auth/changePassword';
  static const String me = 'Auth/me';
  static const String users = 'User';
  static const String addresses = 'UserAddress';

  static const String upload = 'Upload';
  static const String shopSetting = 'ShopSetting';

  //catalog
  static const String categories = 'Category';
  static const String brands = 'Brand';
  static const String units = 'Unit';
  static const String products = 'Product';
  static const String offers = 'Offer';
  static const String shortages = 'Shortage';

  //purchases
  static const String suppliers = 'Supplier';
  static const String supplierPayments = 'SupplierPayment';
  static const String purchaseInvoices = 'PurchaseInvoice';
  static const String purchaseReturns = 'PurchaseReturn';

  //money
  static const String dailySales = 'DailySale';
  static const String expenseTypes = 'ExpenseType';
  static const String expenses = 'Expense';
  static const String workers = 'Worker';
  static const String workerAdvances = 'WorkerAdvance';
  static const String ownerWithdrawals = 'OwnerWithdrawal';
  static const String customerInvoices = 'CustomerInvoice';

  static const String reports = 'Report';
}
