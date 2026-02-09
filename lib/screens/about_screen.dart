
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../models/about.dart';
import '../widgets/about_card.dart';
import '../constants/colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = Provider.of<FirestoreService>(context);

    return Scaffold(
      body: StreamBuilder<AboutChurch?>(
        stream: firestore.getAboutChurch(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final about = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 20),
                CircleAvatar(
                  radius: 60,
                  backgroundColor: AppColors.background,
                  backgroundImage: NetworkImage(about.logoUrl),
                ),
                const SizedBox(height: 16),
                Text(about.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                AboutCard(title: "Vision", content: about.vision, icon: Icons.visibility),
                AboutCard(title: "Mission", content: about.mission, icon: Icons.flag),
                AboutCard(
                    title: "Service Times",
                    content: about.serviceTimes.join("\n"),
                    icon: Icons.access_time
                ),
                AboutCard(title: "Contact", content: "${about.address}\n${about.contactPhone}", icon: Icons.location_on),
              ],
            ),
          );
        },
      ),
    );
  }
}
