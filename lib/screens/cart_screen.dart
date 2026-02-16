import 'package:flutter/material.dart';
import 'package:gamevault/models/game.dart';
import '../data/games.dart';

class CartScreen extends StatelessWidget {
  final Map<String, int> cart;
  final void Function(String id) onAdd;
  final void Function(String id) onRemove;

  const CartScreen({
    super.key,
    required this.cart,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final items = demoGames.where((game) => cart.containsKey(game.id)).toList();

    double total = 0;
    for (final game in items) {
      total += game.price * (cart[game.id] ?? 0);
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: items.isEmpty
          ? const Center(child: Text("Sepet boş 🛒"))
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final game = items[i];
                      final qty = cart[game.id] ?? 0;

                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(game.imageAsset, width: 56, height: 56, fit: BoxFit.cover),
                        ),
                        title: Text(game.title),
                        subtitle: Text("${game.price.toStringAsFixed(2)} ₺"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => onRemove(game.id),
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text("$qty", style: const TextStyle(fontWeight: FontWeight.w800)),
                            IconButton(
                              onPressed: () => onAdd(game.id),
                              icon: const Icon(Icons.add_circle_outline),
                              
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Text("Total", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                      const Spacer(),
                      Text("${total.toStringAsFixed(2)} ₺",
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
