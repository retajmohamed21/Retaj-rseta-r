class UserModel {
  final String id;
  final String name;
  final String email;
  final String? imageUrl;
  final int heartRate;
  final int calories;
  final double weightLbs;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.imageUrl,
    this.heartRate = 0,
    this.calories = 0,
    this.weightLbs = 0,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      imageUrl: json['imageUrl'] as String?,
      heartRate: json['heartRate'] as int? ?? 0,
      calories: json['calories'] as int? ?? 0,
      weightLbs: (json['weightLbs'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'imageUrl': imageUrl,
        'heartRate': heartRate,
        'calories': calories,
        'weightLbs': weightLbs,
      };
}
