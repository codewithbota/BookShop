import 'package:assignment_2/components/book_tile.dart';
import 'package:assignment_2/models/book.dart';
import 'package:assignment_2/models/cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  void addBookToCart(BuildContext ctx, Book book) {
    Provider.of<Cart>(ctx, listen: false).addItemToCart(book);
    print('ADDED: ${book.name}');

    showDialog(
      context: ctx,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Successfully added!'),
        content: const Text('Check your cart'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Consumer<Cart>(
        builder: (context, value, child) => Column(
          children: [
            // search bar
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.symmetric(horizontal: 25),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Search', style: TextStyle(color: Colors.grey)),
                  Icon(Icons.search, color: Colors.grey),
                ],
              ),
            ),

            // message
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 25.0),
              child: Text(
                '"Once you learn to read, you will be forever free." — Frederick Douglass',
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Hot picks🔥',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  const Text(
                    'See all',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 380,
              child: ListView.builder(
                itemCount: value.getBookList().length,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(right: 25),
                itemBuilder: (ctx, index) {
                  Book book = value.getBookList()[index];
                  return BookTile(
                    book: book,
                    onTap: () => addBookToCart(ctx, book), 
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}