import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/book_model.dart';
import '../models/order_model.dart';
import '../services/mock_database.dart';
import 'package:uuid/uuid.dart';

class AppState extends ChangeNotifier {
  final MockDatabaseService _db = MockDatabaseService();
  User? _currentUser;
  final List<OrderItem> _cart = [];

  User? get currentUser => _currentUser;
  List<OrderItem> get cart => _cart;

  bool get isAdmin => _currentUser?.role == 'admin';
  bool get isAuthenticated => _currentUser != null;

  // Auth
  bool login(String email, String password) {
    final user = _db.login(email, password);
    if (user != null) {
      _currentUser = user;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _currentUser = null;
    _cart.clear();
    notifyListeners();
  }

  void register(String name, String email, String password) {
    _db.register(name, email, password);
  }

  // Books
  List<Book> get books => _db.getBooks();

  void addBook(Book book) {
    _db.addBook(book);
    notifyListeners();
  }

  void updateBook(Book book) {
    _db.updateBook(book);
    notifyListeners();
  }

  void deleteBook(String id) {
    _db.deleteBook(id);
    notifyListeners();
  }

  // Cart
  void addToCart(Book book) {
    final index = _cart.indexWhere((item) => item.bookId == book.id);
    if (index != -1) {
       final existing = _cart[index];
       _cart[index] = OrderItem(
         bookId: existing.bookId,
         title: existing.title,
         quantity: existing.quantity + 1,
         price: existing.price,
       );
    } else {
      _cart.add(OrderItem(
        bookId: book.id,
        title: book.title,
        quantity: 1,
        price: book.price,
      ));
    }
    notifyListeners();
  }

  void removeFromCart(String bookId) {
    _cart.removeWhere((item) => item.bookId == bookId);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  double get cartTotal => _cart.fold(0, (sum, item) => sum + (item.price * item.quantity));

  // Orders
  void placeOrder() {
    if (_currentUser == null) return;
    
    final order = Order(
      id: const Uuid().v4(),
      userId: _currentUser!.id,
      date: DateTime.now(),
      totalAmount: cartTotal,
      status: OrderStatus.newOrder,
      items: List.from(_cart),
    );
    
    _db.placeOrder(order);
    clearCart();
    notifyListeners();
  }

  List<Order> get allOrders => _db.getOrders();
  List<Order> get myOrders => _currentUser != null ? _db.getUserOrders(_currentUser!.id) : [];

  void updateOrderStatus(String orderId, OrderStatus status) {
    _db.updateOrderStatus(orderId, status);
    notifyListeners();
  }
}
