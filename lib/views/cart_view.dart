import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartView extends StatelessWidget {
  final List<CartItem> items;
  final VoidCallback onCheckout;
  final void Function(CartItem item) onIncrement;
  final void Function(CartItem item) onDecrement;

  const CartView({
    super.key,
    required this.items,
    required this.onCheckout,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    final total = items.fold<double>(0, (sum, it) => sum + it.lineTotal);
    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: items.isEmpty
          ? const Center(child: Text('Your cart is empty.'))
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(item.product.name),
                  subtitle: Text('${item.quantity} x ${item.product.price}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(onPressed: () => onDecrement(item), icon: const Icon(Icons.remove)),
                      Text(item.quantity.toString()),
                      IconButton(onPressed: () => onIncrement(item), icon: const Icon(Icons.add)),
                    ],
                  ),
                );
              },
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemCount: items.length,
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, -2)),
        ]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Total: ₱${total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ElevatedButton(onPressed: items.isEmpty ? null : onCheckout, child: const Text('Checkout')),
          ],
        ),
      ),
    );
  }
}
