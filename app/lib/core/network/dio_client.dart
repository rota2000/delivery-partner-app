import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:logger/logger.dart';

import 'dio_error_mapper.dart';

const kApiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://127.0.0.1:8080',
);

Dio createDioClient({required Logger logger, String baseUrl = kApiBaseUrl}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 8),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      headers: const {'Content-Type': 'application/json'},
    ),
  );

  final evaluator = DefaultRetryEvaluator(defaultRetryableStatuses).evaluate;

  dio.interceptors.addAll([
    // Retry transient GET reads; POST status updates stay in durable SyncQueue.
    RetryInterceptor(
      dio: dio,
      logPrint: logger.w,
      retries: 2,
      retryDelays: const [Duration(seconds: 1), Duration(seconds: 2)],
      retryEvaluator: (err, attempt) =>
          err.requestOptions.method == 'GET' ? evaluator(err, attempt) : false,
    ),
    LogInterceptor(
      requestHeader: false,
      responseHeader: false,
      error: false,
      logPrint: logger.i,
    ),
    InterceptorsWrapper(
      onError: (err, handler) {
        final appError = mapDioException(err);
        logger.e(
          'HTTP ${err.requestOptions.method} ${err.requestOptions.path}',
          error: appError,
          stackTrace: err.stackTrace,
        );
        handler.next(err.copyWith(error: appError));
      },
    ),
  ]);

  return dio;
}
