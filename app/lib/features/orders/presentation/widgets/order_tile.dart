import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/order.dart';
import '../cubit/orders_cubit.dart';
import '../cubit/orders_state.dart';

class OrderTile extends StatelessWidget {
  const OrderTile({required this.orderId, super.key});

  static const double height = 92;

  final String orderId;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<OrdersCubit, OrdersState, OrderTileViewModel?>(
      selector: (state) => state.tileViewModel(orderId),
      builder: (context, vm) {
        if (vm == null) {
          return const SizedBox.shrink();
        }

        final order = vm.order;
        final status = vm.effectiveStatus;
        final actionLabel = order.status.isTerminalConflict
            ? null
            : status.nextActionLabel;

        return SizedBox(
          height: height,
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(
                color: status.isTerminalConflict
                    ? Colors.red.shade300
                    : Colors.grey.shade300,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Text(
                              order.id,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _StatusChip(
                              status: status,
                              pending: vm.hasPendingSync,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          order.customerName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13),
                        ),
                        Text(
                          order.address,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (actionLabel != null)
                    FilledButton.tonal(
                      onPressed: () => context
                          .read<OrdersCubit>()
                          .advanceOrderStatus(order.id),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        minimumSize: const Size(0, 36),
                      ),
                      child: Text(actionLabel),
                    )
                  else
                    Icon(
                      status == OrderStatus.delivered
                          ? Icons.check_circle
                          : Icons.block,
                      color: status == OrderStatus.delivered
                          ? Colors.green
                          : Colors.red.shade400,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status, required this.pending});

  final OrderStatus status;
  final bool pending;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (status) {
      OrderStatus.assigned => (Colors.blue.shade50, Colors.blue.shade800),
      OrderStatus.pickedUp => (Colors.orange.shade50, Colors.orange.shade900),
      OrderStatus.delivered => (Colors.green.shade50, Colors.green.shade800),
      OrderStatus.cancelled ||
      OrderStatus.reassigned => (Colors.red.shade50, Colors.red.shade800),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            status.label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
          if (pending) ...[
            const SizedBox(width: 4),
            Icon(Icons.schedule, size: 12, color: fg),
          ],
        ],
      ),
    );
  }
}
