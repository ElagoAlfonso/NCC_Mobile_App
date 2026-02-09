
import 'package:flutter/material.dart';

class ManageAnnouncementsScreen extends StatelessWidget {
  const ManageAnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Updates")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add_alert),
      ),
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.campaign),
          title: Text("Announcement ${index + 1}"),
          trailing: const Icon(Icons.edit),
        ),
      ),
    );
  }
}
