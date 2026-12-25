import 'dart:math';

class RetryPolicy {
  RetryPolicy({Random? random}) : _random = random ?? Random();

  static const _baseMs = 1000;
  static const _maxMs = 30000;

  final Random _random;

  Duration nextDelay({required int attempt, Duration? retryAfter}) {
    if (retryAfter != null && retryAfter > Duration.zero) {
      return retryAfter;
    }

    // Exponential backoff: 1s, 2s, 4s, 8s... capped at 30s.
    final delayMs = min(_baseMs * pow(2, min(attempt, 10)).toInt(), _maxMs);

    // Spread retries by +/-25% (0.75x..1.25x) so clients do not retry in lockstep.
    final jitter = 0.75 + _random.nextDouble() * 0.5;
    final ms = min((delayMs * jitter).round(), _maxMs);
    return Duration(milliseconds: ms);
  }
}
