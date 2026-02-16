import 'package:flutter/material.dart';
import '../models/game.dart';
import '../screens/game_card.dart';
import 'game_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Game> favoriteGames;
  final Set<String> favoriteIds;
  final void Function(String id) onToggleFavorite;
  final void Function(String id) onAddToCart;

  const FavoritesScreen({
    super.key,
    required this.favoriteGames,
    required this.favoriteIds,
    required this.onToggleFavorite,
    required this.onAddToCart
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favoriler")),
      body: favoriteGames.isEmpty
          ? const Center(
              child: Text(
                "Henüz favori yok 🥲\nBir oyun kalbe bas, burada belirsin.",
                textAlign: TextAlign.center,
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemCount: favoriteGames.length,
              itemBuilder: (context, i) {
                final game = favoriteGames[i];
                return GameCard(
                  game: game,
                  isFavorite: favoriteIds.contains(game.id),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GameDetailScreen(
                          game: game,
                          isFavorite: favoriteIds.contains(game.id),
                          onFavoriteToggle: () => onToggleFavorite(game.id),
                          onAddToCart: () => onAddToCart,
                        ),
                      ),
                    );
                  },
                  onFavoriteToggle: () => onToggleFavorite(game.id),
                );
              },
            ),
    );
  }
}
