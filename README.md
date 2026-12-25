# Delivery partner app

Flutter app (`app/`) and Dart mock server (`server/`). Built with Flutter 3.47.9 / Dart 3.13.7.

## Mock server

Starts on port 8080 and seeds 2,000 assigned orders (`ORD-0001` to `ORD-2000`):

```bash
dart run server/server.dart
```

Optional flags: `--port=8080`, `--no-chaos`. Partner routes add 300-2,000 ms latency, ~10% `5xx`, and ~6% `429` with `Retry-After`.

## Flutter app

For a USB Android device (default `http://127.0.0.1:8080`):

```bash
adb reverse tcp:8080 tcp:8080
cd app && flutter pub get && flutter run
```

For Android Emulator, pass `--dart-define=API_BASE_URL=http://10.0.2.2:8080`. iOS Simulator works with the default URL.

## Tests

```bash
dart analyze server/server.dart
cd app && flutter analyze && flutter test
```

## Triggering conflicts locally

Stop the server (or disconnect the device), queue a status update on an order, restart the server, then cancel or reassign it before syncing:

```bash
curl -X POST http://127.0.0.1:8080/admin/orders/ORD-0002/cancel
curl -X POST http://127.0.0.1:8080/admin/orders/ORD-0002/reassign
curl -X POST http://127.0.0.1:8080/admin/reset
```
