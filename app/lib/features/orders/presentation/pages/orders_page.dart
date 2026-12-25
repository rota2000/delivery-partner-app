import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../cubit/orders_cubit.dart';
import '../cubit/orders_state.dart';
import '../widgets/order_tile.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      unawaited(context.read<OrdersCubit>().onAppResumed());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OrdersCubit, OrdersState>(
      listenWhen: (prev, curr) =>
          curr.conflictNotice != null &&
          curr.conflictNotice != prev.conflictNotice,
      listener: (context, state) {
        final notice = state.conflictNotice;
        if (notice == null) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(notice.message),
              backgroundColor: Colors.red.shade700,
              duration: const Duration(seconds: 5),
              behavior: SnackBarBehavior.floating,
            ),
          );
      },
      child: Scaffold(
        appBar: AppBar(
          title: BlocSelector<OrdersCubit, OrdersState, (int, int)>(
            selector: (s) => (s.orderIds.length, s.totalOrders),
            builder: (_, counts) {
              final (loaded, total) = counts;
              final subtitle = total > 0 ? ' ($loaded/$total)' : '';
              return Text('Deliveries$subtitle');
            },
          ),
          actions: [
            IconButton(
              tooltip: 'Refresh',
              onPressed: () => context.read<OrdersCubit>().refresh(),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: Column(
          children: [
            const _StatusBanners(),
            Expanded(
              child: BlocBuilder<OrdersCubit, OrdersState>(
                buildWhen: (prev, curr) => prev.pagingState != curr.pagingState,
                builder: (context, state) {
                  final cubit = context.read<OrdersCubit>();
                  return RefreshIndicator(
                    onRefresh: cubit.refresh,
                    child: PagedListView<String?, String>(
                      state: state.pagingState,
                      fetchNextPage: cubit.loadMore,
                      itemExtent: OrderTile.height,
                      physics: const AlwaysScrollableScrollPhysics(),
                      builderDelegate: PagedChildBuilderDelegate<String>(
                        itemBuilder: (_, orderId, _) =>
                            OrderTile(key: ValueKey(orderId), orderId: orderId),
                        firstPageProgressIndicatorBuilder: (_) => const Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(height: 12),
                              Text('Loading assigned orders...'),
                            ],
                          ),
                        ),
                        firstPageErrorIndicatorBuilder: (_, error) =>
                            _CenteredState(
                              icon: Icons.cloud_off,
                              title: 'Could not load orders',
                              message: error.toString(),
                              actionLabel: 'Retry',
                              onAction: cubit.refresh,
                            ),
                        noItemsFoundIndicatorBuilder: (_) => _CenteredState(
                          icon: Icons.inbox_outlined,
                          title: 'No assigned orders',
                          message: 'Tap refresh to check again.',
                          actionLabel: 'Refresh',
                          onAction: cubit.refresh,
                        ),
                        newPageErrorIndicatorBuilder: (_, error) => Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  error.toString(),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.red.shade800,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: cubit.loadMore,
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBanners extends StatelessWidget {
  const _StatusBanners();

  String _pluralUpdates(int count) =>
      count == 1 ? '1 queued update' : '$count queued updates';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      buildWhen: (prev, curr) =>
          prev.isOffline != curr.isOffline ||
          prev.pendingCount != curr.pendingCount ||
          prev.isSyncingQueue != curr.isSyncingQueue ||
          prev.syncErrorMessage != curr.syncErrorMessage ||
          prev.errorMessage != curr.errorMessage ||
          prev.orderIds.isEmpty != curr.orderIds.isEmpty,
      builder: (context, state) {
        final banners = <Widget>[];

        if (state.isOffline || state.pendingCount > 0) {
          final countLabel = _pluralUpdates(state.pendingCount);
          final text = state.isOffline
              ? 'Offline · $countLabel saved on device'
              : state.isSyncingQueue
              ? 'Syncing $countLabel...'
              : '$countLabel · ${state.syncErrorMessage ?? "waiting to retry"}';

          banners.add(
            Container(
              width: double.infinity,
              color: state.isOffline
                  ? Colors.amber.shade100
                  : Colors.blue.shade50,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  if (state.isSyncingQueue)
                    const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  else
                    Icon(
                      state.isOffline ? Icons.wifi_off : Icons.sync,
                      size: 16,
                      color: Colors.black87,
                    ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(text, style: const TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ),
          );
        }

        if (state.orderIds.isNotEmpty && state.errorMessage != null) {
          banners.add(
            Container(
              width: double.infinity,
              color: Colors.red.shade50,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 16,
                    color: Colors.red.shade800,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      state.errorMessage!,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.red.shade900,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.read<OrdersCubit>().refresh(),
                    style: TextButton.styleFrom(
                      minimumSize: Size.zero,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        return Column(mainAxisSize: MainAxisSize.min, children: banners);
      },
    );
  }
}

class _CenteredState extends StatelessWidget {
  const _CenteredState({
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: Colors.grey.shade600),
            const SizedBox(height: 12),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
