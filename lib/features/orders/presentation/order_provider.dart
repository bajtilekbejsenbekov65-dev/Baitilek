import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../src/data/models/models.dart';
import '../../../../src/data/services/mock_database.dart';
import '../../auth/presentation/auth_provider.dart';

class OrderNotifier extends Notifier<List<OrderModel>> {
  @override
  List<OrderModel> build() {
    final authState = ref.watch(authProvider);
    final db = ref.read(mockDatabaseProvider);
    final user = authState.user;
    
    if (user == null) return [];
    
    if (user.role == UserRole.admin) {
      return db.getOrders();
    } else {
      return db.getUserOrders(user.id);
    }
  }

  void createOrder(OrderModel order) {
    ref.read(mockDatabaseProvider).createOrder(order);
    ref.invalidateSelf();
  }

  void updateStatus(String orderId, OrderStatus status) {
    final authState = ref.read(authProvider);
    if (authState.user?.role == UserRole.admin) {
      ref.read(mockDatabaseProvider).updateOrderStatus(orderId, status);
      ref.invalidateSelf();
    }
  }
}

final orderProvider = NotifierProvider<OrderNotifier, List<OrderModel>>(OrderNotifier.new);