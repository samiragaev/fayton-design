import 'package:dio/dio.dart';
import 'package:fayton_design/data/endpoint/base/api_routes.dart';
import 'package:fayton_design/data/endpoint/base/endpoint.dart';
import 'package:fayton_design/data/exception/app_exception.dart';
import 'package:fayton_design/data/service/api/api_interceptor.dart';
import 'package:fayton_design/data/service/storage/token_storage.dart';

class ApiService {
  ApiService(TokenStorage tokenStorage)
    : _dio = Dio(
        BaseOptions(
          baseUrl: ApiRoutes.baseUrl,
          connectTimeout: _timeout,
          receiveTimeout: _timeout,
          contentType: Headers.jsonContentType,
        ),
      ) {
    _dio.interceptors.add(ApiInterceptor(tokenStorage));
  }

  static const Duration _timeout = Duration(seconds: 30);

  final Dio _dio;

  Future<T> task<T>(Endpoint<T> endpoint) async {
    try {
      final response = await _dio.request<dynamic>(
        endpoint.route,
        data: endpoint.body,
        queryParameters: endpoint.queryParameters,
        options: Options(
          method: endpoint.method.name.toUpperCase(),
          extra: {ApiInterceptor.requiresAuthKey: endpoint.requiresAuth},
        ),
      );
      return endpoint.parse(response.data);
    } on DioException catch (exception) {
      throw AppException.fromDio(exception);
    } on TypeError {
      throw const AppException(AppException.unknown);
    }
  }
}
