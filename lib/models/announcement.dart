import 'package:cloud_firestore/cloud_firestore.dart';

class Announcement {
  final String id;
  final String title;
  final String content;
  final DateTime datePosted;
  final String? imageUrl;

  Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.datePosted,
    this.imageUrl,
  });

  factory Announcement.fromMap(String id, Map<String, dynamic> data) {
    return Announcement(
      id: id,
      title: data['title'] ?? '',
      content: data['content'] ?? '',
      datePosted: (data['date_posted'] as Timestamp?)?.toDate() ?? DateTime.now(),
      imageUrl: data['image_url'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
      'date_posted': Timestamp.fromDate(datePosted),
      'image_url': imageUrl,
    };
  }
}
