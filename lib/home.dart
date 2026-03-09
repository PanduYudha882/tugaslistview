import 'package:flutter/material.dart';
import 'pages/default_listview.dart';
import 'pages/builder_listview.dart';
import 'pages/separated_listview.dart';
import 'pages/custom_listview.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget menuButton(BuildContext context, String text, IconData icon, Widget page) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple, size: 30),
        title: Text(text, style: const TextStyle(fontSize: 18)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ListView Flutter Demo"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            menuButton(context, "Default ListView", Icons.list, const DefaultList()),
            menuButton(context, "ListView Builder", Icons.build, const BuilderList()),
            menuButton(context, "ListView Separated", Icons.view_list, const SeparatedList()),
            menuButton(context, "Custom ListView", Icons.movie, const CustomList()),
          ],
        ),
      ),
    );
  }
}