
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';

class MockDatabase {
  final List<UserModel> _users = [
    UserModel(id: '1', name: 'User', email: 'user@test.com', role: UserRole.user),
    UserModel(id: '2', name: 'Admin', email: 'admin@test.com', role: UserRole.admin),
  ];

  final List<BookModel> _books = [
    BookModel(
      id: '1',
      title: 'Clean Code',
      author: 'Robert C. Martin',
      genre: 'Tech',
      price: 45.00,
      description: 'A Handbook of Agile Software Craftsmanship',
      imageUrl: 'https://m.media-amazon.com/images/I/41jEbK-jG+L._SX258_BO1,204,203,200_.jpg',
      quantity: 10,
    ),
    BookModel(
      id: '2',
      title: 'The Great Gatsby',
      author: 'F. Scott Fitzgerald',
      genre: 'Fiction',
      price: 12.50,
      description: 'The story of the mysteriously wealthy Jay Gatsby and his love for Daisy Buchanan.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/7/7a/The_Great_Gatsby_Cover_1925_Retouched.jpg',
      quantity: 5,
    ),
    BookModel(
      id: '3',
      title: 'Flutter Apprentice',
      author: 'Ray Wenderlich Team',
      genre: 'Tech',
      price: 55.00,
      description: 'Learn to build cross-platform apps with Google Flutter',
      imageUrl: 'https://koenig-media.raywenderlich.com/uploads/2021/11/FlutterApprentice-SecondEdition.png',
      quantity: 20,
    ),
    BookModel(
      id: '4',
      title: '1984',
      author: 'George Orwell',
      genre: 'Fiction',
      price: 15.00,
      description: 'A dystopian social science fiction novel.',
      imageUrl: 'https://m.media-amazon.com/images/I/71kxa1-0mfL._AC_UF1000,1000_QL80_.jpg',
      quantity: 15,
    ),
  ];

  final List<OrderModel> _orders = [];

  // Auth
  UserModel? login(String email, String password) {
    // Mock password check: password must be '123456'
    if (password != '123456') return null;
    try {
      return _users.firstWhere((u) => u.email == email);
    } catch (e) {
      return null;
    }
  }

  void register(String name, String email, String password) {
    // Mock register
    _users.add(UserModel(
      id: const Uuid().v4(),
      name: name,
      email: email,
      role: UserRole.user, // Default to user
    ));
  }

  // Books
  List<BookModel> getBooks() => List.unmodifiable(_books);
  
  BookModel? getBook(String id) {
    try {
      return _books.firstWhere((b) => b.id == id);
    } catch (e) {
      return null;
    }
  }

  void addBook(BookModel book) {
    _books.add(book);
  }

  void updateBook(BookModel book) {
    final index = _books.indexWhere((b) => b.id == book.id);
    if (index != -1) {
      _books[index] = book;
    }
  }

  void deleteBook(String id) {
    _books.removeWhere((b) => b.id == id);
  }

  // Orders
  List<OrderModel> getOrders() => List.unmodifiable(_orders);
  
  List<OrderModel> getUserOrders(String userId) {
    return _orders.where((o) => o.userId == userId).toList();
  }

  void createOrder(OrderModel order) {
    _orders.add(order);
    // Decrease quantity
    for (var item in order.items) {
      final index = _books.indexWhere((b) => b.id == item.bookId);
      if (index != -1) {
        final book = _books[index];
        if (book.quantity >= item.quantity) {
          _books[index] = book.copyWith(quantity: book.quantity - item.quantity);
        }
      }
    }
  }

  void updateOrderStatus(String orderId, OrderStatus status) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = _orders[index].copyWith(status: status);
    }
  }
}

final mockDatabaseProvider = Provider((ref) => MockDatabase());
