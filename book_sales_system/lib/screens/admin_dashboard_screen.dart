import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/book_model.dart';
import '../models/order_model.dart';
import 'package:uuid/uuid.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Dashboard'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Books'),
              Tab(text: 'Orders'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ManageBooksTab(),
            ManageOrdersTab(),
          ],
        ),
      ),
    );
  }
}

class ManageBooksTab extends StatelessWidget {
  const ManageBooksTab({super.key});

  void _showBookDialog(BuildContext context, {Book? book}) {
    final titleController = TextEditingController(text: book?.title);
    final authorController = TextEditingController(text: book?.author);
    final priceController = TextEditingController(text: book?.price.toString());
    final genreController = TextEditingController(text: book?.genre);
    final descController = TextEditingController(text: book?.description);
    final urlController = TextEditingController(text: book?.imageUrl);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(book == null ? 'Add Book' : 'Edit Book'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
              TextField(controller: authorController, decoration: const InputDecoration(labelText: 'Author')),
              TextField(controller: priceController, decoration: const InputDecoration(labelText: 'Price'), keyboardType: TextInputType.number),
              TextField(controller: genreController, decoration: const InputDecoration(labelText: 'Genre')),
              TextField(controller: descController, decoration: const InputDecoration(labelText: 'Description')),
              TextField(controller: urlController, decoration: const InputDecoration(labelText: 'Image URL')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final newBook = Book(
                id: book?.id ?? const Uuid().v4(),
                title: titleController.text,
                author: authorController.text,
                genre: genreController.text,
                price: double.tryParse(priceController.text) ?? 0,
                description: descController.text,
                imageUrl: urlController.text,
                quantity: 10,
              );
              final appState = Provider.of<AppState>(context, listen: false);
              if (book == null) {
                appState.addBook(newBook);
              } else {
                appState.updateBook(newBook);
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final books = appState.books;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showBookDialog(context),
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return ListTile(
            leading: Image.network(book.imageUrl, width: 50, errorBuilder: (c,o,s) => const Icon(Icons.book)),
            title: Text(book.title),
            subtitle: Text('\$${book.price}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: () => _showBookDialog(context, book: book)),
                IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => appState.deleteBook(book.id)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ManageOrdersTab extends StatelessWidget {
  const ManageOrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final orders = appState.allOrders;

    return ListView.builder(
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: Column(
            children: [
              ListTile(
                title: Text('Order #${order.id.substring(0, 8)}'),
                subtitle: Text('Total: \$${order.totalAmount}'),
                trailing: DropdownButton<OrderStatus>(
                  value: order.status,
                  items: OrderStatus.values.map((s) => DropdownMenuItem(value: s, child: Text(s.name))).toList(),
                  onChanged: (val) {
                    if (val != null) appState.updateOrderStatus(order.id, val);
                  },
                ),
              ),
              ...order.items.map((item) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.title),
                    Text('x${item.quantity}'),
                  ],
                ),
              )),
            ],
          ),
        );
      },
    );
  }
}
