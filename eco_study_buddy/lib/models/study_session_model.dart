class StudySession {
  final String id;
  final String title;
  final String subject;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final double latitude;
  final double longitude;
  final String locationName;
  final List<String> participants;
  final String createdBy;
  final SessionType type;
  final int maxParticipants;
  final bool isEcoFriendly;
  final int ecoPointsReward;
  final List<String> materials; // Digital materials to reduce paper usage

  StudySession({
    required this.id,
    required this.title,
    required this.subject,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.latitude,
    required this.longitude,
    required this.locationName,
    required this.participants,
    required this.createdBy,
    required this.type,
    this.maxParticipants = 6,
    this.isEcoFriendly = true,
    this.ecoPointsReward = 10,
    this.materials = const [],
  });

  factory StudySession.fromJson(Map<String, dynamic> json) {
    return StudySession(
      id: json['id'],
      title: json['title'],
      subject: json['subject'],
      description: json['description'],
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      latitude: json['latitude'].toDouble(),
      longitude: json['longitude'].toDouble(),
      locationName: json['locationName'],
      participants: List<String>.from(json['participants']),
      createdBy: json['createdBy'],
      type: SessionType.values.firstWhere((e) => e.name == json['type']),
      maxParticipants: json['maxParticipants'] ?? 6,
      isEcoFriendly: json['isEcoFriendly'] ?? true,
      ecoPointsReward: json['ecoPointsReward'] ?? 10,
      materials: List<String>.from(json['materials'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subject': subject,
      'description': description,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
      'participants': participants,
      'createdBy': createdBy,
      'type': type.name,
      'maxParticipants': maxParticipants,
      'isEcoFriendly': isEcoFriendly,
      'ecoPointsReward': ecoPointsReward,
      'materials': materials,
    };
  }
}

enum SessionType {
  outdoor,
  library,
  virtual,
  hybrid;

  String get displayName {
    switch (this) {
      case SessionType.outdoor:
        return 'Outdoor Study';
      case SessionType.library:
        return 'Library Session';
      case SessionType.virtual:
        return 'Virtual Meeting';
      case SessionType.hybrid:
        return 'Hybrid Session';
    }
  }

  String get icon {
    switch (this) {
      case SessionType.outdoor:
        return '🌳';
      case SessionType.library:
        return '📚';
      case SessionType.virtual:
        return '💻';
      case SessionType.hybrid:
        return '🌐';
    }
  }

  int get ecoBonus {
    switch (this) {
      case SessionType.outdoor:
        return 20; // Highest eco bonus for outdoor sessions
      case SessionType.library:
        return 15;
      case SessionType.virtual:
        return 25; // High bonus for reducing travel
      case SessionType.hybrid:
        return 10;
    }
  }
}