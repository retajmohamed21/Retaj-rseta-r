class DoctorModel {
  final String id;
  final String name;
  final String specialty;
  final double rating;
  final int distanceMeters;
  final String imageUrl;
  final bool isAvailable;
  final int reviewCount;
  final String? experience;
  final String? about;

  const DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distanceMeters,
    required this.imageUrl,
    this.isAvailable = true,
    this.reviewCount = 0,
    this.experience,
    this.about,
  });

  String get distanceLabel => '$distanceMeters m away';

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'] as String,
      name: json['name'] as String,
      specialty: json['specialty'] as String,
      rating: (json['rating'] as num).toDouble(),
      distanceMeters: json['distanceMeters'] as int,
      imageUrl: json['imageUrl'] as String,
      isAvailable: json['isAvailable'] as bool? ?? true,
      reviewCount: json['reviewCount'] as int? ?? 0,
      experience: json['experience'] as String?,
      about: json['about'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'specialty': specialty,
        'rating': rating,
        'distanceMeters': distanceMeters,
        'imageUrl': imageUrl,
        'isAvailable': isAvailable,
        'reviewCount': reviewCount,
        'experience': experience,
        'about': about,
      };

  DoctorModel copyWith({
    String? id,
    String? name,
    String? specialty,
    double? rating,
    int? distanceMeters,
    String? imageUrl,
    bool? isAvailable,
    int? reviewCount,
    String? experience,
    String? about,
  }) {
    return DoctorModel(
      id: id ?? this.id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      rating: rating ?? this.rating,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      imageUrl: imageUrl ?? this.imageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      reviewCount: reviewCount ?? this.reviewCount,
      experience: experience ?? this.experience,
      about: about ?? this.about,
    );
  }
}
