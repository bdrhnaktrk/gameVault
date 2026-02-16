class Game {
  final String id;
  final String title;
  final String genre;
  final String imageAsset;
  final String description;
  final double rating;
  final double sizeGb;
  final List<String> screenshots;
  final double price;


  const Game({
    required this.id,
    required this.title,
    required this.genre,
    required this.imageAsset,
    required this.description,
    required this.rating,
    required this.sizeGb,
    required this.screenshots,
    required this.price,
  });
}
