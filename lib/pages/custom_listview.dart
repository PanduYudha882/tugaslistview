import 'package:flutter/material.dart';

class CustomList extends StatelessWidget {
  const CustomList({super.key});

  @override
  Widget build(BuildContext context) {

    List<Map<String, String>> film = [
      {
        "judul": "Avengers Endgame",
        "gambar": "https://upload.wikimedia.org/wikipedia/en/0/0d/Avengers_Endgame_poster.jpg"
      },
      {
        "judul": "Spider Man",
        "gambar": "https://upload.wikimedia.org/wikipedia/en/0/0c/Spider-Man_No_Way_Home_poster.jpg"
      },
      {
        "judul": "Batman",
        "gambar": "https://upload.wikimedia.org/wikipedia/en/8/87/The_Batman_poster.jpg"
      },
      {
        "judul": "Doctor Strange",
        "gambar": "https://upload.wikimedia.org/wikipedia/en/1/17/Doctor_Strange_in_the_Multiverse_of_Madness_poster.jpg"
      }
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Custom ListView"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        itemCount: film.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  film[index]["gambar"]!,
                  width: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                film[index]["judul"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.movie, color: Colors.deepPurple),
            ),
          );
        },
      ),
    );
  }
}