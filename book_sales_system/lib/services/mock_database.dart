import '../models/user_model.dart';
import '../models/book_model.dart';
import '../models/order_model.dart';
import 'package:uuid/uuid.dart';

class MockDatabaseService {
  final List<User> _users = [
    User(id: 'admin1', name: 'Admin', email: 'admin@example.com', role: 'admin'),
    User(id: 'user1', name: 'User', email: 'user@example.com', role: 'user'),
  ];

  final List<Book> _books = [
    Book(
      id: '1',
      title: '1984',
      author: 'George Orwell',
      genre: 'Dystopian',
      price: 15.0,
      description: 'A novel about totalitarianism.',
      imageUrl: 'https://m.media-amazon.com/images/I/71rpa1-kyvL._AC_UF1000,1000_QL80_.jpg',
      quantity: 10,
    ),
    Book(
      id: '2',
      title: 'The Great Gatsby',
      author: 'F. Scott Fitzgerald',
      genre: 'Classic',
      price: 12.0,
      description: 'A story of the Jazz Age.',
      imageUrl: 'https://m.media-amazon.com/images/I/71FTb9X6wsL._AC_UF1000,1000_QL80_.jpg',
      quantity: 5,
    ),
    Book(
      id: '3',
      title: 'Clean Code',
      author: 'Robert C. Martin',
      genre: 'Education',
      price: 30.0,
      description: 'A Handbook of Agile Software Craftsmanship.',
      imageUrl: 'https://m.media-amazon.com/images/I/41xShlnTZTL._SX376_BO1,204,203,200_.jpg',
      quantity: 7,
    ),
  ];

  final List<Order> _orders = [];

  User? login(String email, String password) {
    // Mock password check
    try {
      return _users.firstWhere((u) => u.email == email);
    } catch (e) {
      return null;
    }
  }

  void register(String name, String email, String password) {
    _users.add(User(id: const Uuid().v4(), name: name, email: email, role: 'user'));
  }

  List<Book> getBooks() => _books;

  void addBook(Book book) {
    _books.add(book);
  }

  void updateBook(Book book) {
    final index = _books.indexWhere((b) => b.id == book.id);
    if (index != -1) {
      _books[index] = book;
    }
  }

  void deleteBook(String id) {
    _books.removeWhere((b) => b.id == id);
  }

  void placeOrder(Order order) {
    _orders.add(order);
  }

  List<Order> getOrders() => _orders;

  List<Order> getUserOrders(String userId) {
    return _orders.where((o) => o.userId == userId).toList();
  }

  void updateOrderStatus(String orderId, OrderStatus status) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index].status = status;
    }
  }
}
