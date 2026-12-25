import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../../domain/entities/pending_update.dart';

/// Persists the offline FIFO mutation queue in Hive CE as a single JSON array.
class OrdersLocalDataSource {
  OrdersLocalDataSource._(this._queueBox);

  static const _queueBoxName = 'pending_queue';
  static const _queueKey = 'items';

  final Box<String> _queueBox;

  static Future<OrdersLocalDataSource> open({String? storagePath}) async {
    if (storagePath != null) {
      Hive.init(storagePath);
    }
    final queueBox = await Hive.openBox<String>(_queueBoxName);
    return OrdersLocalDataSource._(queueBox);
  }

  Future<List<PendingUpdate>> getPendingUpdates() async {
    final raw = _queueBox.get(_queueKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    final decoded = (jsonDecode(raw) as List<dynamic>)
        .cast<Map<String, dynamic>>();
    return decoded.map(PendingUpdate.fromJson).toList();
  }

  Future<void> savePendingUpdates(List<PendingUpdate> updates) async {
    final encoded = jsonEncode(
      updates.map((item) => item.toJson()).toList(growable: false),
    );
    await _queueBox.put(_queueKey, encoded);
    await _queueBox.flush();
  }

  Future<void> close() => _queueBox.close();
}
