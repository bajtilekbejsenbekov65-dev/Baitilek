import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import 'package:intl/intl.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final orders = appState.myOrders;

    return Scaffold(
      appBar: AppBar(title: const Text('My Orders')),
      body: orders.isEmpty
          ? const Center(child: Text('No orders yet'))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return ExpansionTile(
                  title: Text('Order #${order.id.substring(0, 8)}'),
                  subtitle: Text('${DateFormat('yyyy-MM-dd').format(order.date)} - \$${order.totalAmount.toStringAsFixed(2)}'),
                  trailing: Chip(
                    label: Text(order.status.name),
                    backgroundColor: order.status.name == 'newOrder' ? Colors.blue[100] : 
                                   order.status.name == 'processing' ? Colors.orange[100] : Colors.green[100],
                  ),
                  children: order.items.map((item) => ListTile(
                    title: Text(item.title),
                    subtitle: Text('Qty: ${item.quantity}'),
                    trailing: Text('\$${item.price}'),
                  )).toList(),
                );
              },
            ),
    );
  }
}
