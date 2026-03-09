import 'package:flutter/material.dart';

class SeparatedList extends StatelessWidget {
  const SeparatedList({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> film = [
      "Avengers",
      "Spider Man",
      "Batman",
      "Iron Man",
      "Thor"
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("ListView Separated")),
      body: ListView.separated(
        itemCount: film.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(film[index]),
          );
        },
      ),
    );
  }
}