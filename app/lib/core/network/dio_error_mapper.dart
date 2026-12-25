import 'dart:io';

import 'package:dio/dio.dart';

import '../error/app_error.dart';

const _networkTypes = {
  DioExceptionType.connectionTimeout,
  DioExceptionType.sendTimeout,
  DioExceptionType.receiveTimeout,
  DioExceptionType.transformTimeout,
  DioExceptionType.connectionError,
};

AppError mapDioException(DioException err) {
  if (err.error is AppError) return err.error as AppError;

  final status = err.response?.statusCode;
  final data = err.response?.data;
  final payload = data is Map ? data.cast<String, dynamic>() : null;
  final msg = payload?['error'] as String?;

  return switch (status) {
    429 => RateLimitError(
      retryAfter: _parseRetryAfter(err.response?.headers.value('retry-after')),
      message: msg ?? 'Too many requests. Waiting before retry.',
      cause: err,
      stackTrace: err.stackTrace,
    ),
    409 => ConflictError(
      message: msg ?? 'Order was updated on the server while offline.',
      serverPayload: payload,
      cause: err,
      stackTrace: err.stackTrace,
    ),
    final int code when code >= 500 => ServerError(
      statusCode: code,
      message: msg ?? 'Server error ($code).',
      cause: err,
      stackTrace: err.stackTrace,
    ),
    null
        when _networkTypes.contains(err.type) || err.error is SocketException =>
      NetworkError(cause: err, stackTrace: err.stackTrace),
    _ => UnknownError(
      message: msg ?? err.message ?? 'Request failed.',
      cause: err,
      stackTrace: err.stackTrace,
    ),
  };
}

Duration? _parseRetryAfter(String? raw) {
  final value = raw?.trim();
  if (value == null || value.isEmpty) return null;

  final seconds = int.tryParse(value);
  if (seconds != null && seconds > 0) return Duration(seconds: seconds);

  try {
    final diff = HttpDate.parse(value).difference(DateTime.now().toUtc());
    return diff > Duration.zero && diff <= const Duration(minutes: 5)
        ? diff
        : null;
  } catch (_) {
    return null;
  }
}
