import 'package:dio/dio.dart';
import 'package:fayton_design/data/service/storage/token_storage.dart';
import 'package:flutter/foundation.dart';

class ApiInterceptor extends Interceptor {
  ApiInterceptor(this._tokenStorage);

  static const String requiresAuthKey = 'requiresAuth';

  final TokenStorage _tokenStorage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[requiresAuthKey] == true) {
      final token = await _tokenStorage.accessToken;
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
    }
    if (kDebugMode) debugPrint('➡️ ${options.method} ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      debugPrint('✅ ${response.statusCode} ${response.requestOptions.uri}');
    }
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (kDebugMode) {
      debugPrint('❌ ${err.response?.statusCode} ${err.requestOptions.uri}');
    }
    if (err.response?.statusCode == 401) await _tokenStorage.clear();
    handler.next(err);
  }
}
