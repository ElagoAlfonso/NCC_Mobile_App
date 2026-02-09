
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/sermon.dart';
import '../models/announcement.dart';
import '../models/about.dart';
import 'cache_service.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<Sermon>> getSermons() {
    return _db.collection('sermons').orderBy('date', descending: true).snapshots().map((snapshot) {
      final sermons = snapshot.docs.map((doc) => Sermon.fromMap(doc.id, doc.data())).toList();
      CacheService.saveSermons(sermons.map((s) => s.toMap()).toList());
      return sermons;
    });
  }

  Stream<List<Announcement>> getAnnouncements() {
    return _db.collection('announcements').orderBy('date_posted', descending: true).snapshots().map((snapshot) {
      final announcements = snapshot.docs.map((doc) => Announcement.fromMap(doc.id, doc.data())).toList();
      CacheService.saveAnnouncements(announcements.map((a) => a.toMap()).toList());
      return announcements;
    });
  }

  Stream<AboutChurch?> getAboutChurch() {
    return _db.collection('about_church').doc('main').snapshots().map((doc) {
      if (!doc.exists) return null;
      final data = doc.data()!;
      CacheService.saveAbout(data);
      return AboutChurch.fromMap(data);
    });
  }

  // Combined feed for Home screen
  Stream<List<dynamic>> getCombinedFeed() {
    // In a real app, use RxDart to combine streams.
    // Here we return a simple mock or combined list logic.
    return getSermons().map((sermons) => sermons.cast<dynamic>());
  }
}
