import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../src/data/models/models.dart';

class CartNotifier extends Notifier<List<OrderItem>> {
  @override
  List<OrderItem> build() {
    return [];
  }

  void addToCart(BookModel book) {
    // Check if already in cart
    final index = state.indexWhere((item) => item.bookId == book.id);
    if (index != -1) {
      // Increment
      final item = state[index];
      if (item.quantity < book.quantity) {
        // Create new list
        final newState = List<OrderItem>.from(state);
        newState[index] = OrderItem(
          bookId: item.bookId,
          bookTitle: item.bookTitle,
          quantity: item.quantity + 1,
          price: item.price,
        );
        state = newState;
      }
    } else {
      state = [
        ...state,
        OrderItem(
          bookId: book.id,
          bookTitle: book.title,
          quantity: 1,
          price: book.price,
        ),
      ];
    }
  }

  void removeFromCart(String bookId) {
    state = state.where((item) => item.bookId != bookId).toList();
  }

  void clearCart() {
    state = [];
  }

  double get total => state.fold(0, (sum, item) => sum + (item.price * item.quantity));
}

final cartProvider = NotifierProvider<CartNotifier, List<OrderItem>>(CartNotifier.new);