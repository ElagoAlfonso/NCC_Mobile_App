
import 'package:flutter/material.dart';
import '../widgets/live_player.dart';
import '../constants/styles.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LivePlayer(videoId: '5qap5aO4i9A'), // Dynamic ID from Firestore
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Sunday Morning Worship", style: AppStyles.heading1),
                const SizedBox(height: 8),
                Text(
                  "Join us live for our weekly service. We are broadcasting simultaneously to YouTube and Facebook via Restream.",
                  style: AppStyles.bodyText,
                ),
                const SizedBox(height: 24),
                _buildSocialButton(Icons.video_library, "Watch on YouTube"),
                const SizedBox(height: 12),
                _buildSocialButton(Icons.facebook, "Watch on Facebook"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton(IconData icon, String label) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
      ),
    );
  }
}
