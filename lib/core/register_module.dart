import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firebase/auth_service.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Dio get dio {
    final dio = Dio(
      BaseOptions(
        baseUrl: const String.fromEnvironment(
          'API_BASE',
          defaultValue:
          'https://angebotstool-adapter-azureapp.redmoss-85e6a349.westus2.azurecontainerapps.io',
        ),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(AuthInterceptor(dio));

    return dio;
  }

  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}

class $RegisterModule extends RegisterModule {}

class AuthInterceptor extends Interceptor {

  AuthInterceptor(this._dio);

  final Dio _dio;

  static const _max401Retries = 4;
  static const _retryDelay = Duration(seconds: 1);
  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    final token = await AuthService.instance.getIdToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  @override
  Future<void> onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) async {
    final statusCode = err.response?.statusCode;
    if (statusCode != 401) return handler.next(err);

    final original = err.requestOptions;

    // attempt counter per request (avoid infinite loop)
    final attempt = (original.extra['auth_retry_attempt'] as int?) ?? 0;
    if (attempt >= _max401Retries) return handler.next(err);

    // Wait a bit (claims propagation window after registration)
    await Future.delayed(_retryDelay);

    // ✅ Force refresh ONLY ONCE (first retry)
    final shouldForceRefresh = attempt == 0;

    final token = await AuthService.instance.getIdToken(
      forceRefresh: shouldForceRefresh,
    );

    // If we can't get a token, don't try to sign out here — just bubble error
    if (token == null) return handler.next(err);

    final newOptions = Options(
      method: original.method,
      headers: {
        ...original.headers,
        'Authorization': 'Bearer $token',
      },
      responseType: original.responseType,
      contentType: original.contentType,
      followRedirects: original.followRedirects,
      listFormat: original.listFormat,
      receiveDataWhenStatusError: original.receiveDataWhenStatusError,
      sendTimeout: original.sendTimeout,
      receiveTimeout: original.receiveTimeout,
    );

    try {
      final response = await _dio.request<dynamic>(
        original.path,
        data: original.data,
        queryParameters: original.queryParameters,
        options: newOptions.copyWith(
          extra: {
            ...original.extra,
            'auth_retry_attempt': attempt + 1,
          },
        ),
      );
      return handler.resolve(response);
    } catch (e) {
      if (e is DioException) return handler.next(e);
      return handler.next(err);
    }
  }

}