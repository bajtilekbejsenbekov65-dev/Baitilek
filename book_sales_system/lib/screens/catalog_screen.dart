import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/book_model.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String _searchQuery = '';
  String? _selectedGenre;

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final user = appState.currentUser;
    List<Book> books = appState.books;

    if (_searchQuery.isNotEmpty) {
      books = books.where((b) => 
        b.title.toLowerCase().contains(_searchQuery.toLowerCase()) || 
        b.author.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }

    if (_selectedGenre != null) {
      books = books.where((b) => b.genre == _selectedGenre).toList();
    }

    final genres = appState.books.map((b) => b.genre).toSet().toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
          if (user != null)
            PopupMenuButton(
              onSelected: (value) {
                if (value == 'logout') {
                  appState.logout();
                  Navigator.pushReplacementNamed(context, '/');
                } else if (value == 'orders') {
                  Navigator.pushNamed(context, '/orders');
                } else if (value == 'admin' && appState.isAdmin) {
                  Navigator.pushNamed(context, '/admin');
                }
              },
              itemBuilder: (context) => [
                if (appState.isAdmin)
                  const PopupMenuItem(value: 'admin', child: Text('Admin Panel')),
                const PopupMenuItem(value: 'orders', child: Text('My Orders')),
                const PopupMenuItem(value: 'logout', child: Text('Logout')),
              ],
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _selectedGenre == null,
                  onSelected: (val) => setState(() => _selectedGenre = null),
                ),
                ...genres.map((g) => Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: FilterChip(
                    label: Text(g),
                    selected: _selectedGenre == g,
                    onSelected: (val) => setState(() => _selectedGenre = val ? g : null),
                  ),
                )),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/book_details', arguments: book),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    elevation: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Image.network(
                            book.imageUrl, 
                            fit: BoxFit.cover,
                            width: double.infinity,
                            errorBuilder: (c, o, s) => const Center(child: Icon(Icons.book, size: 50)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                              Text(book.author, style: TextStyle(color: Colors.grey[600], fontSize: 12), maxLines: 1),
                              const SizedBox(height: 4),
                              Text('\$${book.price.toStringAsFixed(2)}', style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
