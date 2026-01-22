
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import 'cart_provider.dart';
import '../../orders/presentation/order_provider.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../../../src/data/models/models.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final total = ref.read(cartProvider.notifier).total;

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: cartItems.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
                const SizedBox(height: 16),
                const Text('Your cart is empty'),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => context.go('/'), 
                  child: const Text('Go Shopping')
                ),
              ],
            ),
          )
        : Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: cartItems.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    return ListTile(
                      title: Text(item.bookTitle),
                      subtitle: Text('\$${item.price} x ${item.quantity}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '\$${(item.price * item.quantity).toStringAsFixed(2)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              ref.read(cartProvider.notifier).removeFromCart(item.bookId);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Card(
                margin: const EdgeInsets.all(16),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total:', style: TextStyle(fontSize: 18)),
                          Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () {
                             _checkout(context, ref, cartItems, total);
                          },
                          child: const Text('Checkout'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
    );
  }

  void _checkout(BuildContext context, WidgetRef ref, List<OrderItem> items, double total) {
    final user = ref.read(authProvider).user;
    if (user == null) return;

    final order = OrderModel(
      id: const Uuid().v4(),
      userId: user.id,
      userName: user.name,
      date: DateTime.now(),
      total: total,
      status: OrderStatus.newOrder,
      items: items,
    );

    ref.read(orderProvider.notifier).createOrder(order);
    ref.read(cartProvider.notifier).clearCart();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Order Placed!'),
        content: const Text('Thank you for your purchase.'),
        actions: [
          TextButton(
            onPressed: () {
              context.pop(); // close dialog
              context.go('/orders');
            },
            child: const Text('View Orders'),
          ),
        ],
      ),
    );
  }
}
