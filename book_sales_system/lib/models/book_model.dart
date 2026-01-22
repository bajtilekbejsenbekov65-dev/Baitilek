class Book {
  final String id;
  final String title;
  final String author;
  final String genre;
  final double price;
  final String description;
  final String imageUrl;
  int quantity;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.quantity,
  });
}
