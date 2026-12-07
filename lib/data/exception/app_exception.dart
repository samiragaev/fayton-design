import 'package:dio/dio.dart';

class AppException implements Exception {
  const AppException(this.message, {this.statusCode});

  factory AppException.fromDio(DioException exception) {
    return switch (exception.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => const AppException(timeout),
      DioExceptionType.connectionError => const AppException(noInternet),
      _ => AppException(
        _readMessage(exception.response?.data) ?? unknown,
        statusCode: exception.response?.statusCode,
      ),
    };
  }

  static const String noInternet = 'İnternet bağlantısı yoxdur.';
  static const String timeout = 'Sorğunun vaxtı bitdi. Yenidən cəhd edin.';
  static const String unknown = 'Xəta baş verdi. Yenidən cəhd edin.';

  final String message;
  final int? statusCode;

  static String? _readMessage(Object? data) {
    if (data is! Map) return null;

    final details = data['properties']?['details'];
    if (details is List && details.isNotEmpty) return details.first.toString();

    return (data['message'] ?? data['detail'] ?? data['title'])?.toString();
  }

  @override
  String toString() => 'AppException($statusCode): $message';
}
