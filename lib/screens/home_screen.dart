import 'package:flutter/material.dart';
import 'game_list_screen.dart';
import 'favorites_screen.dart';
import '../data/games.dart';
import '../models/game.dart';
import 'cart_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  final Set<String> favorites = {};
  final Map<String, int> cart = {};

  void toggleFavorite(String id) {
    setState(() {
      favorites.contains(id) ? favorites.remove(id) : favorites.add(id);
    });
  }
  void addToCart(String id) {
    setState(() => cart[id] = (cart[id] ?? 0) + 1);
  }

  void removeFromCart(String id) {
    setState(() {
      final q = cart[id] ?? 0;
      if (q <= 1) cart.remove(id);
      else cart[id] = q - 1;
    });
  }

  int get cartCount => cart.values.fold(0, (a, b) => a + b);

  void openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CartScreen(
          cart: cart,
          onAdd: addToCart,
          onRemove: removeFromCart,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Game> favGames =
        demoGames.where((g) => favorites.contains(g.id)).toList();

    final pages = [
      GameListScreen(
        favorites: favorites,
        onToggleFavorite: toggleFavorite,
        onAddToCart: addToCart,
        onCartPressed: openCart,
        cartCount: cartCount,
      ),
      FavoritesScreen(
        favoriteGames: favGames,
        favoriteIds: favorites,
        onToggleFavorite: toggleFavorite,
        onAddToCart: addToCart,
      ),
    ];

    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.videogame_asset_outlined),
            label: "Library",
          ),
          NavigationDestination(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.favorite_border),
                if (favorites.isNotEmpty)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        favorites.length.toString(),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            label: "Favorites",
          ),
        ],

      ),
    );
  }
}
