class StudyUser {
  final String id;
  final String name;
  final String email;
  final String university;
  final List<String> subjects;
  final double latitude;
  final double longitude;
  final int ecoPoints;
  final String profileImage;
  final StudyLevel level;
  final List<String> achievements;
  final DateTime lastActive;
  final bool isOnline;
  final int carbonSaved; // grams of CO2 saved through digital studying

  StudyUser({
    required this.id,
    required this.name,
    required this.email,
    required this.university,
    required this.subjects,
    required this.latitude,
    required this.longitude,
    this.ecoPoints = 0,
    this.profileImage = '',
    this.level = StudyLevel.seedling,
    this.achievements = const [],
    required this.lastActive,
    this.isOnline = false,
    this.carbonSaved = 0,
  });

  factory StudyUser.fromJson(Map<String, dynamic> json) {
    return StudyUser(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      university: json['university'],
      subjects: List<String>.from(json['subjects']),
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      ecoPoints: json['ecoPoints'] ?? 0,
      profileImage: json['profileImage'] ?? '',
      level: StudyLevel.values.firstWhere((e) => e.name == json['level']),
      achievements: List<String>.from(json['achievements'] ?? []),
      lastActive: DateTime.parse(json['lastActive']),
      isOnline: json['isOnline'] ?? false,
      carbonSaved: json['carbonSaved'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'university': university,
      'subjects': subjects,
      'latitude': latitude,
      'longitude': longitude,
      'ecoPoints': ecoPoints,
      'profileImage': profileImage,
      'level': level.name,
      'achievements': achievements,
      'lastActive': lastActive.toIso8601String(),
      'isOnline': isOnline,
      'carbonSaved': carbonSaved,
    };
  }
}

enum StudyLevel {
  seedling,
  sprout,
  sapling,
  tree,
  forest;

  String get displayName {
    switch (this) {
      case StudyLevel.seedling:
        return 'Seedling';
      case StudyLevel.sprout:
        return 'Sprout';
      case StudyLevel.sapling:
        return 'Sapling';
      case StudyLevel.tree:
        return 'Tree';
      case StudyLevel.forest:
        return 'Forest Guardian';
    }
  }

  String get emoji {
    switch (this) {
      case StudyLevel.seedling:
        return '🌱';
      case StudyLevel.sprout:
        return '🌿';
      case StudyLevel.sapling:
        return '🌳';
      case StudyLevel.tree:
        return '🌲';
      case StudyLevel.forest:
        return '🌲🌳🌲';
    }
  }

  int get requiredPoints {
    switch (this) {
      case StudyLevel.seedling:
        return 0;
      case StudyLevel.sprout:
        return 100;
      case StudyLevel.sapling:
        return 500;
      case StudyLevel.tree:
        return 1500;
      case StudyLevel.forest:
        return 5000;
    }
  }
}