
class Sermon {
  final String id;
  final String title;
  final DateTime date;
  final String? speaker;
  final String description;
  final String? pptUrl;
  final List<String> slides; // List of image URLs for the slides
  final List<String> highlights;
  final String? mediaUrl;

  Sermon({
    required this.id,
    required this.title,
    required this.date,
    this.speaker,
    required this.description,
    this.pptUrl,
    this.slides = const [],
    this.highlights = const [],
    this.mediaUrl,
  });

  factory Sermon.fromMap(String id, Map<String, dynamic> data) {
    return Sermon(
      id: id,
      title: data['title'] ?? '',
      date: (data['date'] as dynamic)?.toDate() ?? DateTime.now(),
      speaker: data['speaker'],
      description: data['description'] ?? '',
      pptUrl: data['ppt_url'],
      slides: List<String>.from(data['slides'] ?? []),
      highlights: List<String>.from(data['highlights'] ?? []),
      mediaUrl: data['media_url'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'date': date,
      'speaker': speaker,
      'description': description,
      'ppt_url': pptUrl,
      'slides': slides,
      'highlights': highlights,
      'media_url': mediaUrl,
    };
  }
}
