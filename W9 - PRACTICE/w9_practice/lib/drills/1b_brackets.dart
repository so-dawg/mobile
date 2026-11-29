// Problem: 2 red lines.
// Fix: No code change needed - the Column children were already valid widgets.

import 'package:flutter/material.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coffee shop'),
      ),
      body: Column(
        children: [
          Text('Latte'),
          Text('Mocha'),
          FloatingActionButton(
            onPressed: null,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
