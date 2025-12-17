import 'package:flutter/material.dart';
import 'package:granddevoir/book.dart';
import 'package:granddevoir/details.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {

  final List<Book> _allBooks = [
    Book(
      titre: "Le MALI heureux",
      auteur: "Albert Camus",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3m972e8FEvBi7ETC03avlJcZDg8nT9dWLSw&s",
      isAvailable: true,
    ),
    Book(
      titre: "HISTOIRE DE 1984",
      auteur: "George Orwell",
      imageUrl: "https://picsum.photos/200/300?1",
      isAvailable: false,
    ),
    Book(
      titre: "Le Petit Prince",
      auteur: "Antoine de Saint-Exupéry",
      imageUrl: "https://picsum.photos/200/300?2",
      isAvailable: true,
    ),
    Book(
      titre: "LE ROYAUME DES CIEUX",
      auteur: "Paulo Coelho",
      imageUrl: "https://picsum.photos/200/300?3",
      isAvailable: true,
    ),
    Book(
      titre: "FLUTTER",
      auteur: "un savant",
      imageUrl: "https://picsum.photos/200/300?4",
      isAvailable: false,
    ),
    Book(
      titre: "Fondation",
      auteur: "Isaac diarra",
      imageUrl: "https://picsum.photos/200/300?5",
      isAvailable: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 7, 7, 7),
      appBar: AppBar(
        title: const Text("BIBLIOTHEQUE NUMERIQUE"), 
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 1, 1, 6),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: _allBooks.length, 
          itemBuilder: (context, index) {
            final book = _allBooks[index];

            Color dispoColor = book.isAvailable ? Colors.green : Colors.red;
            String dispoText = book.isAvailable ? "Disponible" : "Indisponible";

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                contentPadding: const EdgeInsets.all(10),

                leading: Image.network(
                  book.imageUrl,
                  width: 50,
                  height: 80,
                  fit: BoxFit.cover,
                ),
                title: Text(
                  book.titre,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(book.auteur, style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 5),
                    Text(
                      dispoText,
                      style: TextStyle(
                        color: dispoColor,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookDetailPage(book: book),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
