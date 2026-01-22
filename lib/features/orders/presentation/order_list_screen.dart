
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'order_provider.dart';
import '../../../../src/data/models/models.dart';

class OrderListScreen extends ConsumerWidget {
  const OrderListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(orderProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: orders.isEmpty
        ? const Center(child: Text('No orders found'))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                child: ExpansionTile(
                  title: Text('Order #${order.id.substring(0, 8)}'),
                  subtitle: Text(
                    '${DateFormat.yMMMd().format(order.date)} - \$${order.total.toStringAsFixed(2)}',
                  ),
                  trailing: Chip(
                    label: Text(
                      order.status.name.toUpperCase(),
                      style: const TextStyle(fontSize: 10),
                    ),
                    backgroundColor: _getStatusColor(order.status),
                  ),
                  children: order.items.map((item) => ListTile(
                    title: Text(item.bookTitle),
                    subtitle: Text('Qty: ${item.quantity}'),
                    trailing: Text('\$${item.price.toStringAsFixed(2)}'),
                  )).toList(),
                ),
              );
            },
          ),
    );
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.newOrder: return Colors.blue[100]!;
      case OrderStatus.processing: return Colors.orange[100]!;
      case OrderStatus.sold: return Colors.green[100]!;
    }
  }
}
