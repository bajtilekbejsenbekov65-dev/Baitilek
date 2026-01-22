enum OrderStatus { newOrder, processing, sold }

class OrderItem {
  final String bookId;
  final String title;
  final int quantity;
  final double price;

  OrderItem({
    required this.bookId,
    required this.title,
    required this.quantity,
    required this.price,
  });
}

class Order {
  final String id;
  final String userId;
  final DateTime date;
  final double totalAmount;
  OrderStatus status;
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.userId,
    required this.date,
    required this.totalAmount,
    required this.status,
    required this.items,
  });
}
