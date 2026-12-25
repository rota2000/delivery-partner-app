import 'dart:convert';
import 'dart:io';
import 'dart:math';

typedef _Reply = (int status, Map<String, dynamic> body, String? note);

final _rng = Random();
final _orders = <Map<String, dynamic>>[];
final _byId = <String, Map<String, dynamic>>{};
final _appliedKeys = <String, (int, Map<String, dynamic>)>{};

Future<void> main(List<String> args) async {
  var port = 8080;
  for (final arg in args) {
    if (arg.startsWith('--port=')) {
      port = int.parse(arg.split('=').last);
    }
  }
  final chaos = !args.contains('--no-chaos');

  _seedOrders();
  final server = await HttpServer.bind(InternetAddress.anyIPv4, port);
  stdout.writeln(
    'Mock server on http://127.0.0.1:$port (2000 orders, chaos=${chaos ? "on" : "off"})',
  );

  await for (final req in server) {
    _handle(req, chaos);
  }
}

// Generates 2,000 deterministic assigned orders in memory.
void _seedOrders() {
  _orders.clear();
  _byId.clear();
  _appliedKeys.clear();

  const names = [
    'Aarav Sharma',
    'Priya Patel',
    'Rohan Verma',
    'Ananya Nair',
    'Kabir Mehta',
    'Sneha Iyer',
    'Vikram Rao',
    'Neha Kulkarni',
  ];
  const streets = [
    'MG Road',
    'Indiranagar 100ft Rd',
    'Koramangala 4th Block',
    'HSR Layout',
    'Jayanagar 9th Block',
    'Whitefield Main Rd',
    'Banjara Hills',
    'Bandra West',
  ];

  final base = DateTime.now().toUtc().subtract(const Duration(hours: 2));
  for (var i = 1; i <= 2000; i++) {
    final id = 'ORD-${i.toString().padLeft(4, '0')}';
    final order = <String, dynamic>{
      'id': id,
      'customerName': names[i % names.length],
      'address': '${10 + (i % 190)} ${streets[i % streets.length]}',
      'status': 'assigned',
      'version': 1,
      'updatedAt': base.add(Duration(seconds: i * 3)).toIso8601String(),
    };
    _orders.add(order);
    _byId[id] = order;
  }
}

Future<void> _handle(HttpRequest req, bool chaos) async {
  final sw = Stopwatch()..start();
  _Reply reply;

  try {
    reply = await _route(req, chaos);
  } on FormatException {
    reply = (400, {'error': 'Invalid JSON'}, null);
  } catch (e) {
    stderr.writeln('Server error: $e');
    reply = (500, {'error': 'Internal server error'}, null);
  }

  final (status, body, note) = reply;
  req.response
    ..statusCode = status
    ..headers.contentType = ContentType.json
    ..write(jsonEncode(body));
  await req.response.close();

  final ts = DateTime.now().toIso8601String().substring(11, 19);
  final query = req.uri.hasQuery ? '?${req.uri.query}' : '';
  final tag = note == null ? '' : ' [$note]';
  stdout.writeln(
    '[$ts] ${req.method} ${req.uri.path}$query -> $status (${sw.elapsedMilliseconds}ms)$tag',
  );
}

Future<_Reply> _route(HttpRequest req, bool chaos) async {
  final method = req.method;
  final seg = req.uri.pathSegments;

  if (method == 'GET' && req.uri.path == '/health') {
    return (200, {'ok': true, 'orders': _orders.length}, null);
  }

  // Admin routes skip chaos so local 409/reset calls stay instant.
  if (method == 'POST' && seg.isNotEmpty && seg[0] == 'admin') {
    return _handleAdmin(seg);
  }

  if (chaos) {
    final failure = await _maybeChaos(req);
    if (failure != null) {
      return failure;
    }
  }

  if (method == 'GET' && req.uri.path == '/orders') {
    return _getOrders(req);
  }

  if (method == 'POST' &&
      seg.length == 3 &&
      seg[0] == 'orders' &&
      seg[2] == 'status') {
    return _updateOrderStatus(req, seg[1]);
  }

  return (404, {'error': 'Not found'}, null);
}

_Reply _handleAdmin(List<String> seg) {
  if (seg.length == 2 && seg[1] == 'reset') {
    _seedOrders();
    return (200, {'ok': true}, 'reset');
  }

  if (seg.length == 4 &&
      seg[1] == 'orders' &&
      (seg[3] == 'cancel' || seg[3] == 'reassign')) {
    final order = _byId[seg[2]];
    if (order == null) {
      return (404, {'error': 'Order not found'}, null);
    }

    final status = seg[3] == 'cancel' ? 'cancelled' : 'reassigned';
    order['status'] = status;
    order['version'] = (order['version'] as int) + 1;
    order['updatedAt'] = DateTime.now().toUtc().toIso8601String();
    return (200, {'order': Map<String, dynamic>.from(order)}, status);
  }

  return (404, {'error': 'Not found'}, null);
}

// Simulates mobile network latency, ~10% 5xx errors, and ~6% 429 rate limits.
Future<_Reply?> _maybeChaos(HttpRequest req) async {
  final delayMs = 300 + _rng.nextInt(1701);
  await Future<void>.delayed(Duration(milliseconds: delayMs));

  final roll = _rng.nextDouble();
  if (roll < 0.10) {
    final code = _rng.nextBool() ? 500 : 503;
    return (code, {'error': 'Server error ($code)'}, '5xx');
  }

  if (roll < 0.16) {
    final waitSeconds = 2 + _rng.nextInt(4);
    req.response.headers.set('Retry-After', '$waitSeconds');
    return (
      429,
      {'error': 'Rate limit exceeded. Retry after ${waitSeconds}s.'},
      '429 Retry-After=${waitSeconds}s',
    );
  }

  return null;
}

// Offset-based cursor pagination over the 2,000 orders.
_Reply _getOrders(HttpRequest req) {
  final offset = int.tryParse(req.uri.queryParameters['cursor'] ?? '0');
  if (offset == null || offset < 0) {
    return (400, {'error': 'Invalid cursor'}, null);
  }

  final limit = (int.tryParse(req.uri.queryParameters['limit'] ?? '') ?? 50)
      .clamp(1, 100);
  final end = min(offset + limit, _orders.length);
  final page = offset >= _orders.length
      ? <Map<String, dynamic>>[]
      : _orders.sublist(offset, end);
  final nextCursor = end < _orders.length ? '$end' : null;

  return (
    200,
    {'orders': page, 'nextCursor': nextCursor, 'total': _orders.length},
    'count=${page.length} next=$nextCursor',
  );
}

Future<_Reply> _updateOrderStatus(HttpRequest req, String orderId) async {
  final raw = await utf8.decoder.bind(req).join();
  final body = (jsonDecode(raw) as Map).cast<String, dynamic>();

  final key =
      req.headers.value('idempotency-key') ?? body['idempotencyKey'] as String?;
  if (key == null || key.trim().isEmpty) {
    return (400, {'error': 'Missing Idempotency-Key'}, null);
  }

  // Return the original response if this idempotency key was already processed.
  final replay = _appliedKeys[key];
  if (replay != null) {
    return (replay.$1, replay.$2, 'replay');
  }

  final order = _byId[orderId];
  if (order == null) {
    return (404, {'error': 'Order not found'}, null);
  }

  final next = body['status'];
  if (next != 'picked_up' && next != 'delivered') {
    return (400, {'error': 'Unsupported status'}, null);
  }

  final current = order['status'] as String;
  final valid =
      (current == 'assigned' && next == 'picked_up') ||
      (current == 'picked_up' && next == 'delivered');

  // Reject cancelled/reassigned orders or out-of-order transitions with 409 + current state.
  if (!valid) {
    final message = switch (current) {
      'cancelled' => 'Order $orderId was cancelled while you were offline.',
      'reassigned' => 'Order $orderId was reassigned to another partner.',
      _ => 'Cannot move order $orderId from $current to $next.',
    };
    final payload = {
      'error': message,
      'order': Map<String, dynamic>.from(order),
    };
    _appliedKeys[key] = (409, payload);
    return (409, payload, 'conflict=$current');
  }

  order['status'] = next;
  order['version'] = (order['version'] as int) + 1;
  order['updatedAt'] = DateTime.now().toUtc().toIso8601String();

  final payload = {'order': Map<String, dynamic>.from(order)};
  _appliedKeys[key] = (200, payload);
  return (200, payload, '$current->$next');
}
