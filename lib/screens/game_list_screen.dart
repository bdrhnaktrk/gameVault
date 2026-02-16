import 'package:flutter/material.dart';
import '../data/games.dart';
import '../models/game.dart';
import '../widget/game_card.dart';
import 'game_detail_screen.dart';

class GameListScreen extends StatefulWidget {
  final Set<String> favorites;
  final void Function(String id) onToggleFavorite;
  final VoidCallback onCartPressed;
  final int cartCount;
  final void Function(String id) onAddToCart;


  const GameListScreen({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
    required this.onAddToCart,
    required this.cartCount,
    required this.onCartPressed

  });

  @override
  State<GameListScreen> createState() => _GameListScreenState();
}

class _GameListScreenState extends State<GameListScreen> {
  String query = "";

  List<Game> get filteredGames {
    if (query.isEmpty) return demoGames;
    return demoGames
        .where((g) => g.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final games = filteredGames;

    return Scaffold(
      appBar: AppBar(
        title: const Text("GameVault"),
        actions: [
          IconButton(
            onPressed: widget.onCartPressed,
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined),
                if (widget.cartCount > 0)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        widget.cartCount.toString(),
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.black),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => query = v),
              style: const TextStyle(fontSize: 15),
              decoration: InputDecoration(
                hintText: "Oyun ara...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white.withOpacity(0.06),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.10)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.7),
                    width: 1.2,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),

              itemCount: games.length,
              itemBuilder: (context, i) {
                final game = games[i];
                final isFav = widget.favorites.contains(game.id);

                return GameCard(
                  game: game,
                  isFavorite: isFav,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GameDetailScreen(
                          game: game,
                          isFavorite: isFav,
                          onFavoriteToggle: () => widget.onToggleFavorite(game.id),
                          onAddToCart: () => widget.onAddToCart(game.id),
                        ),
                      ),
                    );
                  },
                  onFavoriteToggle: () => widget.onToggleFavorite(game.id),
                  onAddToCart: () => widget.onAddToCart(game.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
