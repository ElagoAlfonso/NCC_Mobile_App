
import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/sermon_card.dart';
import '../widgets/announcement_card.dart';
import '../constants/colors.dart';
import '../services/firestore_service.dart';
import '../models/sermon.dart';
import '../models/announcement.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'GraceStream',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: -1),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.admin_panel_settings_outlined),
            onPressed: () => Navigator.pushNamed(context, '/admin_login'),
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: _buildBody(),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildFeed();
      case 1:
        return const Center(child: Text("Sermon Archive"));
      case 2:
        return const Center(child: Text("Announcements"));
      case 3:
        return const Center(child: Text("Live Stream"));
      case 4:
        return const Center(child: Text("About Church"));
      default:
        return _buildFeed();
    }
  }

  Widget _buildFeed() {
    final firestore = Provider.of<FirestoreService>(context);

    return RefreshIndicator(
      onRefresh: () async => setState(() {}),
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Today's Updates",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          StreamBuilder<List<dynamic>>(
            stream: firestore.getCombinedFeed(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (snapshot.hasError) {
                return SliverFillRemaining(
                  child: Center(child: Text("Error: ${snapshot.error}")),
                );
              }

              final items = snapshot.data ?? [];

              if (items.isEmpty) {
                return const SliverFillRemaining(
                  child: Center(child: Text("No content available.")),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = items[index];
                    if (item is Sermon) {
                      return SermonCard(sermon: item);
                    } else if (item is Announcement) {
                      return AnnouncementCard(announcement: item);
                    }
                    return const SizedBox.shrink();
                  },
                  childCount: items.length,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
