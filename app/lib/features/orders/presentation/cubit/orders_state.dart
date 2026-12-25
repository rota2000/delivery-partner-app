import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../domain/entities/order.dart';
import '../../domain/entities/pending_update.dart';

part 'orders_state.freezed.dart';
part 'orders_state.g.dart';

@freezed
abstract class ConflictNotice with _$ConflictNotice {
  const factory ConflictNotice({
    required int id,
    required String orderId,
    required String message,
  }) = _ConflictNotice;
}

@freezed
abstract class OrderTileViewModel with _$OrderTileViewModel {
  const OrderTileViewModel._();

  const factory OrderTileViewModel({
    required Order order,
    required OrderStatus effectiveStatus,
    required int pendingCount,
  }) = _OrderTileViewModel;

  bool get hasPendingSync => pendingCount > 0;
}

@freezed
abstract class OrdersState with _$OrdersState {
  const OrdersState._();

  @JsonSerializable(explicitToJson: true)
  const factory OrdersState({
    @Default(false) bool hasLoadedOnce,
    @Default(<String>[]) List<String> orderIds,
    @Default(<String, Order>{}) Map<String, Order> ordersById,
    @Default(0) int totalOrders,
    DateTime? lastSyncedAt,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, List<PendingUpdate>>{})
    Map<String, List<PendingUpdate>> pendingByOrder,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(0)
    int pendingCount,
    @JsonKey(includeFromJson: false, includeToJson: false) String? nextCursor,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool isRefreshing,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool isLoadingMore,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool isSyncingQueue,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool isOffline,
    @JsonKey(includeFromJson: false, includeToJson: false) String? errorMessage,
    @JsonKey(includeFromJson: false, includeToJson: false)
    String? loadMoreError,
    @JsonKey(includeFromJson: false, includeToJson: false)
    String? syncErrorMessage,
    @JsonKey(includeFromJson: false, includeToJson: false)
    ConflictNotice? conflictNotice,
  }) = _OrdersState;

  factory OrdersState.fromJson(Map<String, dynamic> json) =>
      _$OrdersStateFromJson(json);

  bool get hasMore => nextCursor != null;

  PagingState<String?, String> get pagingState {
    if (orderIds.isEmpty) {
      return PagingState<String?, String>(
        error: errorMessage,
        hasNextPage: !hasLoadedOnce || errorMessage != null,
        isLoading: isRefreshing,
      );
    }

    return PagingState<String?, String>(
      pages: [orderIds],
      keys: const [null],
      error: loadMoreError,
      hasNextPage: hasMore,
      isLoading: isLoadingMore,
    );
  }

  OrderTileViewModel? tileViewModel(String orderId) {
    final order = ordersById[orderId];
    if (order == null) {
      return null;
    }

    final pending = pendingByOrder[orderId] ?? const [];
    // Terminal server conflict states win over any locally queued status.
    final effectiveStatus =
        (!order.status.isTerminalConflict && pending.isNotEmpty)
        ? pending.last.targetStatus
        : order.status;

    return OrderTileViewModel(
      order: order,
      effectiveStatus: effectiveStatus,
      pendingCount: pending.length,
    );
  }
}
