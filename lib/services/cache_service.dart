
import 'package:hive_flutter/hive_flutter.dart';

class CacheService {
  static Future<void> init() async {
    await Hive.openBox('sermons_cache');
    await Hive.openBox('announcements_cache');
    await Hive.openBox('about_cache');
  }

  static void saveSermons(List<Map<String, dynamic>> sermons) {
    final box = Hive.box('sermons_cache');
    box.put('items', sermons);
  }

  static List<Map<String, dynamic>> getCachedSermons() {
    final box = Hive.box('sermons_cache');
    final List? data = box.get('items');
    if (data == null) return [];
    return data.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  static void saveAnnouncements(List<Map<String, dynamic>> announcements) {
    final box = Hive.box('announcements_cache');
    box.put('items', announcements);
  }

  static List<Map<String, dynamic>> getCachedAnnouncements() {
    final box = Hive.box('announcements_cache');
    final List? data = box.get('items');
    if (data == null) return [];
    return data.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  static void saveAbout(Map<String, dynamic> about) {
    final box = Hive.box('about_cache');
    box.put('data', about);
  }

  static Map<String, dynamic>? getCachedAbout() {
    final box = Hive.box('about_cache');
    final dynamic data = box.get('data');
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }
}
