

enum UserRole { user, admin }

class UserModel {
  final String id;
  final String name;
  final String email;
  final UserRole role;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });
}

class BookModel {
  final String id;
  final String title;
  final String author;
  final String genre;
  final double price;
  final String description;
  final String imageUrl;
  final int quantity;

  BookModel({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.quantity,
  });

  BookModel copyWith({
    String? title,
    String? author,
    String? genre,
    double? price,
    String? description,
    String? imageUrl,
    int? quantity,
  }) {
    return BookModel(
      id: this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      genre: genre ?? this.genre,
      price: price ?? this.price,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      quantity: quantity ?? this.quantity,
    );
  }
}

enum OrderStatus { newOrder, processing, sold }

class OrderItem {
  final String bookId;
  final String bookTitle; // store for history
  final int quantity;
  final double price;

  OrderItem({
    required this.bookId,
    required this.bookTitle,
    required this.quantity,
    required this.price,
  });
}

class OrderModel {
  final String id;
  final String userId;
  final String userName;
  final DateTime date;
  final double total;
  final OrderStatus status;
  final List<OrderItem> items;

  OrderModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.date,
    required this.total,
    required this.status,
    required this.items,
  });
  
  OrderModel copyWith({OrderStatus? status}) {
    return OrderModel(
      id: this.id,
      userId: this.userId,
      userName: this.userName,
      date: this.date,
      total: this.total,
      status: status ?? this.status,
      items: this.items,
    );
  }
}
