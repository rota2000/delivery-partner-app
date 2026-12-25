import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart' hide Order;
import 'package:logger/logger.dart';

import '../../../../core/error/app_error.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/pending_update.dart';
import '../../domain/repositories/orders_repository.dart';
import '../../domain/services/sync_queue.dart';
import 'orders_state.dart';

@injectable
class OrdersCubit extends HydratedCubit<OrdersState> {
  OrdersCubit(
    this._repository,
    this._syncQueue,
    this._connectivity,
    this._logger,
  ) : super(const OrdersState());

  static const _staleAfter = Duration(seconds: 60);

  final OrdersRepository _repository;
  final SyncQueue _syncQueue;
  final Connectivity _connectivity;
  final Logger _logger;

  final Map<String, Future<void>> _inFlight = {};
  int _refreshEpoch = 0;
  int _conflictSeq = 0;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;

  Future<void> initialize() async {
    _syncQueue.onChanged = _onQueueChanged;
    _connectivitySub ??= _connectivity.onConnectivityChanged.listen(
      _onConnectivityChanged,
    );

    final results = await _connectivity.checkConnectivity();
    if (!isClosed) {
      emit(state.copyWith(isOffline: _isOffline(results)));
    }

    await _syncQueue.initialize();
    _onQueueChanged(null);
    if (!state.isOffline && _syncQueue.items.isNotEmpty) {
      unawaited(_syncQueue.flush());
    }
    await refresh();
  }

  Future<void> refresh() => _dedupe('refresh', () => _fetchPage());

  Future<void> loadMore() {
    if (state.isRefreshing) return Future.value();
    if (state.orderIds.isEmpty) return refresh();
    final cursor = state.nextCursor;
    if (cursor == null) return Future.value();
    return _dedupe('page:$cursor', () => _fetchPage(cursor: cursor));
  }

  Future<void> _fetchPage({String? cursor}) async {
    final isRefresh = cursor == null;
    final epoch = isRefresh ? ++_refreshEpoch : _refreshEpoch;

    emit(
      isRefresh
          ? state.copyWith(
              isRefreshing: true,
              isLoadingMore: false,
              errorMessage: null,
              loadMoreError: null,
            )
          : state.copyWith(isLoadingMore: true, loadMoreError: null),
    );

    try {
      final page = await _repository.fetchOrders(cursor: cursor);
      if (isClosed || epoch != _refreshEpoch) return;

      final ordersById = isRefresh
          ? <String, Order>{}
          : Map<String, Order>.from(state.ordersById);
      final orderIds = isRefresh
          ? <String>[]
          : List<String>.from(state.orderIds);

      for (final order in page.orders) {
        if (!ordersById.containsKey(order.id)) orderIds.add(order.id);
        ordersById[order.id] = order;
      }

      emit(
        state.copyWith(
          hasLoadedOnce: true,
          orderIds: List.unmodifiable(orderIds),
          ordersById: Map.unmodifiable(ordersById),
          nextCursor: page.nextCursor,
          totalOrders: page.total,
          isRefreshing: false,
          isLoadingMore: false,
          lastSyncedAt: isRefresh ? DateTime.now().toUtc() : state.lastSyncedAt,
          errorMessage: null,
          loadMoreError: null,
        ),
      );
    } on AppError catch (err) {
      if (isClosed || epoch != _refreshEpoch) return;
      emit(
        isRefresh
            ? state.copyWith(isRefreshing: false, errorMessage: err.message)
            : state.copyWith(isLoadingMore: false, loadMoreError: err.message),
      );
    } catch (err, st) {
      _logger.e('Order fetch failed', error: err, stackTrace: st);
      if (isClosed || epoch != _refreshEpoch) return;
      const msg = 'Could not load orders.';
      emit(
        isRefresh
            ? state.copyWith(isRefreshing: false, errorMessage: msg)
            : state.copyWith(isLoadingMore: false, loadMoreError: msg),
      );
    }
  }

  Future<void> onAppResumed() async {
    if (!state.isOffline && _syncQueue.items.isNotEmpty) {
      unawaited(_syncQueue.flush());
    }
    final last = state.lastSyncedAt;
    if (last == null || DateTime.now().toUtc().difference(last) > _staleAfter) {
      await refresh();
    }
  }

  Future<void> advanceOrderStatus(String orderId) async {
    final vm = state.tileViewModel(orderId);
    final next = vm?.order.status.isTerminalConflict == true
        ? null
        : vm?.effectiveStatus.nextPartnerStatus;
    if (next == null) return;

    await _syncQueue.enqueue(orderId: orderId, targetStatus: next);
    if (!state.isOffline) {
      unawaited(_syncQueue.flush());
    }
  }

  @override
  OrdersState? fromJson(Map<String, dynamic> json) =>
      OrdersState.fromJson(json);

  @override
  Map<String, dynamic>? toJson(OrdersState state) =>
      state.orderIds.isEmpty ? null : state.toJson();

  Future<void> _dedupe(String key, Future<void> Function() task) {
    return _inFlight[key] ??= task().whenComplete(() => _inFlight.remove(key));
  }

  void _onQueueChanged(OrderUpdateResult? result) {
    if (isClosed) return;

    final grouped = <String, List<PendingUpdate>>{};
    for (final item in _syncQueue.items) {
      grouped.putIfAbsent(item.orderId, () => []).add(item);
    }

    var ordersById = state.ordersById;
    var errorMessage = state.errorMessage;
    var conflictNotice = state.conflictNotice;

    switch (result) {
      case OrderUpdateSuccess(:final order):
        ordersById = {...ordersById, order.id: order};
        errorMessage = null;
      case OrderUpdateConflict(:final serverOrder, :final message):
        ordersById = {...ordersById, serverOrder.id: serverOrder};
        errorMessage = null;
        conflictNotice = ConflictNotice(
          id: ++_conflictSeq,
          orderId: serverOrder.id,
          message: message,
        );
      case null:
        break;
    }

    emit(
      state.copyWith(
        ordersById: ordersById,
        pendingByOrder: grouped,
        pendingCount: _syncQueue.items.length,
        isSyncingQueue: _syncQueue.isSyncing,
        syncErrorMessage: _syncQueue.lastError,
        errorMessage: errorMessage,
        conflictNotice: conflictNotice,
      ),
    );
  }

  void _onConnectivityChanged(List<ConnectivityResult> results) {
    if (isClosed) return;
    final offline = _isOffline(results);
    final reconnected = state.isOffline && !offline;
    emit(state.copyWith(isOffline: offline));

    if (!offline && _syncQueue.items.isNotEmpty) {
      unawaited(_syncQueue.flush());
    }
    if (reconnected && (state.orderIds.isEmpty || state.errorMessage != null)) {
      unawaited(refresh());
    }
  }

  bool _isOffline(List<ConnectivityResult> results) =>
      results.every((r) => r == ConnectivityResult.none);

  @override
  Future<void> close() async {
    _syncQueue.onChanged = null;
    await _connectivitySub?.cancel();
    return super.close();
  }
}
