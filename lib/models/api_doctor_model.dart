class ApiDoctor {
  final int doctorId;
  final String name;
  final double? averageRating;
  final String specialty;
  final String location;
  String? imageUrl;

  ApiDoctor({
    required this.doctorId,
    required this.name,
    this.averageRating,
    required this.specialty,
    required this.location,
    this.imageUrl,
  });

  factory ApiDoctor.fromJson(Map<String, dynamic> json) {
    return ApiDoctor(
      doctorId: json['doctorId'] ?? 0,
      name: json['name'] ?? 'Unknown',
      averageRating: json['averageRating'] != null
          ? (json['averageRating'] as num).toDouble()
          : null,
      specialty: json['specialty'] ?? 'General',
      location: json['location'] ?? 'Unknown',
    );
  }

  bool get isTopDoctor => averageRating != null && averageRating! >= 4.0;
}