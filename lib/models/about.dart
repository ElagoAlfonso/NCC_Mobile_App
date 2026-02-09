
class AboutChurch {
  final String name;
  final String logoUrl;
  final String description;
  final String vision;
  final String mission;
  final List<String> serviceTimes;
  final String address;
  final String contactEmail;
  final String contactPhone;
  final String facebookUrl;
  final String youtubeUrl;

  AboutChurch({
    required this.name,
    required this.logoUrl,
    required this.description,
    required this.vision,
    required this.mission,
    required this.serviceTimes,
    required this.address,
    required this.contactEmail,
    required this.contactPhone,
    required this.facebookUrl,
    required this.youtubeUrl,
  });

  factory AboutChurch.fromMap(Map<String, dynamic> data) {
    return AboutChurch(
      name: data['name'] ?? '',
      logoUrl: data['logo_url'] ?? '',
      description: data['description'] ?? '',
      vision: data['vision'] ?? '',
      mission: data['mission'] ?? '',
      serviceTimes: List<String>.from(data['service_times'] ?? []),
      address: data['address'] ?? '',
      contactEmail: data['contact_email'] ?? '',
      contactPhone: data['contact_phone'] ?? '',
      facebookUrl: data['facebook_url'] ?? '',
      youtubeUrl: data['youtube_url'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'logo_url': logoUrl,
      'description': description,
      'vision': vision,
      'mission': mission,
      'service_times': serviceTimes,
      'address': address,
      'contact_email': contactEmail,
      'contact_phone': contactPhone,
      'facebook_url': facebookUrl,
      'youtube_url': youtubeUrl,
    };
  }
}
