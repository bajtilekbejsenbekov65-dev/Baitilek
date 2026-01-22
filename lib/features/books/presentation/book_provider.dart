import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../src/data/models/models.dart';
import '../../../../src/data/services/mock_database.dart';

class BookNotifier extends Notifier<List<BookModel>> {
  @override
  List<BookModel> build() {
    return ref.read(mockDatabaseProvider).getBooks();
  }

  void loadBooks() {
    state = ref.read(mockDatabaseProvider).getBooks();
  }

  void filter({String? query, String? genre, double? maxPrice}) {
    var books = ref.read(mockDatabaseProvider).getBooks();
    
    if (query != null && query.isNotEmpty) {
      books = books.where((b) => 
        b.title.toLowerCase().contains(query.toLowerCase()) || 
        b.author.toLowerCase().contains(query.toLowerCase())
      ).toList();
    }
    
    if (genre != null && genre.isNotEmpty) {
      books = books.where((b) => b.genre == genre).toList();
    }
    
    if (maxPrice != null) {
      books = books.where((b) => b.price <= maxPrice).toList();
    }
    
    state = books;
  }

  void addBook(BookModel book) {
    ref.read(mockDatabaseProvider).addBook(book);
    loadBooks();
  }

  void updateBook(BookModel book) {
    ref.read(mockDatabaseProvider).updateBook(book);
    loadBooks();
  }

  void deleteBook(String id) {
    ref.read(mockDatabaseProvider).deleteBook(id);
    loadBooks();
  }
}

final bookProvider = NotifierProvider<BookNotifier, List<BookModel>>(BookNotifier.new);