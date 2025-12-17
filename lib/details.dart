import 'package:flutter/material.dart';
import 'package:granddevoir/loginPage.dart';

class BookDetailPage extends StatelessWidget {
  final book; 
  const BookDetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 196, 192, 192),
      appBar: AppBar(
        title: Text(book.titre),
        backgroundColor: const Color.fromARGB(255, 0, 1, 10),
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            book.imageUrl,
            height: 300,
            fit: BoxFit.contain,
          
          ),

          const SizedBox(height: 20),

          Text(
            book.titre,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 6, 8, 62),
            ),
          ),

          const SizedBox(height: 10),
          
          Text(
            "AUTEUR: ${book.auteur}",
            style: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 52, 39, 39)),
          ),

          const SizedBox(height: 20),


          Text(
            book.isAvailable ? "Disponible" : "Indisponible",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: book.isAvailable ? Colors.green : Colors.red,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "DESCRIPTION",
            style: TextStyle(
              fontSize: 20, 
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 13, 16, 102),
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Ce livre est un grand classique de la littérature. "
            "Il explore des thèmes profonds et universels qui marquent "
            "les lecteurs de toutes les générations.",
            style: TextStyle(fontSize: 18, height: 1.4),
          ),

          const SizedBox(height: 40),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 194, 41, 41),
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Loginpage()),
              );
            },
            child: const Text(
              "Se déconnecter",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
