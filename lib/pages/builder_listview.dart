import 'package:flutter/material.dart';

class BuilderList extends StatelessWidget {
  const BuilderList({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> film = [
      "Avengers",
      "Spider Man",
      "Batman",
      "Iron Man",
      "Thor",
      "Hulk",
      "Doctor Strange",
      "Black Panther"
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("ListView Builder")),
      body: ListView.builder(
        itemCount: film.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.movie),
            title: Text(film[index]),
          );
        },
      ),
    );
  }
}