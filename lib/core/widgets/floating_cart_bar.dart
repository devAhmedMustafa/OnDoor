import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FloatingCartBar extends StatelessWidget {
  final int itemsCount;
  final double total;
  const FloatingCartBar({super.key, this.itemsCount = 0, this.total = 0.0});

  @override
  Widget build(BuildContext context) {
    if (itemsCount == 0) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(bottom: 48),
      child: FloatingActionButton.extended(
        onPressed: () => context.push('/cart'),
        label: Text('$itemsCount items | \$${total.toStringAsFixed(2)}'),
        icon: const Icon(Icons.shopping_cart),
      ),
    );
  }
}
