import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp serves as the entry point for the Flutter app
    return const MaterialApp(
      home: CartScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => CartScreenState();
}

class CartScreenState extends State<CartScreen> {
  int _count = 0;

  // setState() here notifies the framework that the internal state (_count)
  // has changed, triggering a rebuild of the UI to show the incremented value.
  void _add() => setState(() => _count++);

  // setState() here ensures the UI reflects the decremented value; 
  // it also ensures the business logic (min 0) is processed during the rebuild.
  void _remove() => setState(() {
        if (_count > 0) _count--;
      });

  // Resets the counter to zero and rebuilds the UI
  void _clear() => setState(() => _count = 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [
            // Exercise Step 6: Change color to Colors.green and use Hot Reload
            const Icon(Icons.shopping_cart, size: 72, color: Colors.blue),
            Text('Items in cart: $_count', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center, 
              children: [
                ElevatedButton(onPressed: _add, child: const Text('Add Item')),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _remove,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                  child: const Text('Remove Item'),
                ),
              ],
            ),
            TextButton(onPressed: _clear, child: const Text('Clear Cart')),
          ],
        ),
      ),
    );
  }
}