import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_error.freezed.dart';

@freezed
sealed class AppError with _$AppError implements Exception {
  const AppError._();

  const factory AppError.network({
    @Default('No internet connection.') String message,
    Object? cause,
    StackTrace? stackTrace,
  }) = NetworkError;

  const factory AppError.server({
    required int statusCode,
    @Default('Server temporarily unavailable.') String message,
    Object? cause,
    StackTrace? stackTrace,
  }) = ServerError;

  const factory AppError.rateLimit({
    Duration? retryAfter,
    @Default('Too many requests. Waiting before retry.') String message,
    Object? cause,
    StackTrace? stackTrace,
  }) = RateLimitError;

  const factory AppError.conflict({
    required String message,
    Map<String, dynamic>? serverPayload,
    Object? cause,
    StackTrace? stackTrace,
  }) = ConflictError;

  const factory AppError.unknown({
    @Default('Something went wrong. Please try again.') String message,
    Object? cause,
    StackTrace? stackTrace,
  }) = UnknownError;

  bool get isRetryable => switch (this) {
    NetworkError() || ServerError() || RateLimitError() => true,
    ConflictError() || UnknownError() => false,
  };
}
