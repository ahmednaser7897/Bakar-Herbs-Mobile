import 'package:dio/dio.dart';

import '../../data/storage/local/app_prefs.dart';
import '../../my_app.dart';
import '../api_urls.dart';
import '../app_router.dart';
import '../di/module/dio_module.dart';

// The access token lives one hour. On a 401 this asks for a new one and repeats
// the request, so the user never notices. If that fails, it opens the login.
//
// QueuedInterceptor handles one error at a time: five requests that fail together
// ask for one new token, not five.
class AuthInterceptor extends QueuedInterceptor {
  final Dio _dio;
  final AppPreferences _preferences;
  AuthInterceptor(this._dio, this._preferences);

  static const String _retried = 'retried';

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final request = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        request.extra[_retried] == true ||
        !_preferences.isUserLogin) {
      return handler.next(err);
    }
    final sentToken = request.headers[authorization];
    if (sentToken == "Bearer ${_preferences.userToken}") {
      final refreshed = await _refresh();
      if (refreshed == null) return handler.next(err); // no internet
      if (!refreshed) {
        await _preferences.logOut();
        navigatorKey.currentState?.pushNamedAndRemoveUntil(
          Routes.loginScreen,
          (route) => false,
        );
        return handler.next(err);
      }
    }
    try {
      request.extra[_retried] = true;
      request.headers[authorization] = "Bearer ${_preferences.userToken}";
      final data = request.data;
      // A form can be sent only once
      if (data is FormData) request.data = data.clone();
      handler.resolve(await _plainDio().fetch(request));
    } on DioException catch (error) {
      handler.next(error);
    }
  }

  // Without this interceptor, otherwise it would wait for itself
  Dio _plainDio() =>
      Dio(BaseOptions(baseUrl: ApiUrls.baseApiUrl))
        ..httpClientAdapter = _dio.httpClientAdapter;

  // null = the server couldn't be reached, so the session isn't closed
  Future<bool?> _refresh() async {
    try {
      final response = await _plainDio().post(
        ApiUrls.refreshToken,
        data: {'refreshToken': _preferences.refreshToken},
      );
      final token = response.data['data']?['token'];
      if (response.data['status'] != true || token == null) return false;
      _preferences.userToken = token;
      _dio.updateHeader(_preferences);
      return true;
    } on DioException catch (_) {
      return null;
    }
  }
}
