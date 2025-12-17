class Book {
  final String titre;
  final String auteur;
  final String imageUrl;
  final bool isAvailable;

  Book({
    required this.titre,
    required this.auteur,
    required this.imageUrl,
    this.isAvailable = true,
  });
}