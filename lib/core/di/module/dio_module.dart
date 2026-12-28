import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../data/storage/local/app_prefs.dart';
import '../../api_urls.dart';
import '../../constants.dart';
import '../../network/auth_interceptor.dart';

const String applicationJson = "application/json";
const String accept = 'accept';
const String acceptLanguage = 'Accept-Language';
const String authorization = 'Authorization';

@module
abstract class DioModule {
  @preResolve
  @factoryMethod
  Future<Dio> getDio(AppPreferences preferences) async {
    Dio dio = Dio();
    // Certificates made on this computer are accepted only while developing
    if (kDebugMode) {
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () =>
          HttpClient()..badCertificateCallback = (_, _, _) => true;
    }
    dio.updateHeader(preferences);
    dio.interceptors.add(AuthInterceptor(dio, preferences));
    if (kDebugMode) {
      // Headers and bodies stay out of the log: they carry tokens and passwords
      dio.interceptors.add(
        PrettyDioLogger(
          request: true,
          requestHeader: false,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          logPrint: (object) {
            log(object.toString());
          },
        ),
      );
    }
    return dio;
  }
}

extension DioHeader on Dio {
  void updateHeader(AppPreferences preferences) {
    options = BaseOptions(
      // The clients have no address of their own: a generator would freeze the
      // default one in them and --dart-define would change nothing
      baseUrl: ApiUrls.baseApiUrl,
      headers: {
        accept: applicationJson,
        if (preferences.userToken.isNotEmpty)
          authorization: "Bearer ${preferences.userToken}",
        acceptLanguage: preferences.lang,
      },
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(milliseconds: Constants.apiTimeOut),
      sendTimeout: const Duration(milliseconds: Constants.apiTimeOut),
    );
  }
}
