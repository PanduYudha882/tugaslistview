import 'package:flutter/material.dart';

class DefaultList extends StatelessWidget {
  const DefaultList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Default ListView")),
      body: ListView(
        children: const [
          ListTile(title: Text("Avengers")),
          ListTile(title: Text("Spider Man")),
          ListTile(title: Text("Batman")),
          ListTile(title: Text("Iron Man")),
          ListTile(title: Text("Doctor Strange")),
        ],
      ),
    );
  }
}