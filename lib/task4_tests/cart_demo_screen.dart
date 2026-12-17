import 'package:flutter/material.dart';

import '../cart.dart';

class CartDemoScreen extends StatefulWidget {
  const CartDemoScreen({super.key});

  @override
  State<CartDemoScreen> createState() => _CartDemoScreenState();
}

class _CartDemoScreenState extends State<CartDemoScreen> {
  final _cart = Cart();

  void _tryAdd(String id, int qty) {
    try {
      _cart.add(id, qty);
    } on ArgumentError catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('ArgumentError: ${e.message}')),
      );
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Завдання 4 — Cart')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Кількість товарів у кошику: ${_cart.count}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _tryAdd('apple', 1),
                  child: const Text('+ apple (1)'),
                ),
                ElevatedButton(
                  onPressed: () => _tryAdd('apple', 2),
                  child: const Text('+ apple (2)'),
                ),
                ElevatedButton(
                  onPressed: () => _tryAdd('pear', 3),
                  child: const Text('+ pear (3)'),
                ),
                OutlinedButton(
                  onPressed: () => _tryAdd('bad', 0),
                  child: const Text('add qty=0 (помилка)'),
                ),
                OutlinedButton(
                  onPressed: () {
                    _cart.remove('apple');
                    setState(() {});
                  },
                  child: const Text('remove apple'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Unit-тести для Cart, widget-тест SearchScreen і тест UserApi з MockClient '
              'запускаються командою: flutter test',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}