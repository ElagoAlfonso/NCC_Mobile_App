
import 'package:flutter/material.dart';

class ManageSermonsScreen extends StatelessWidget {
  const ManageSermonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Sermons")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) => ListTile(
          title: Text("Sermon ${index + 1}"),
          subtitle: const Text("Speaker Name • Oct 24, 2024"),
          trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () {}),
        ),
      ),
    );
  }
}
