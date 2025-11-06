import 'package:flutter/material.dart';
import '../models/study_session_model.dart';

class SessionProvider extends ChangeNotifier {
  List<StudySession> _sessions = [];
  List<StudySession> _mySessions = [];
  bool _isLoading = false;

  List<StudySession> get sessions => _sessions;
  List<StudySession> get mySessions => _mySessions;
  bool get isLoading => _isLoading;

  void setSessions(List<StudySession> sessions) {
    _sessions = sessions;
    notifyListeners();
  }

  void addSession(StudySession session) {
    _sessions.add(session);
    notifyListeners();
  }

  void joinSession(String sessionId, String userId) {
    final sessionIndex = _sessions.indexWhere((s) => s.id == sessionId);
    if (sessionIndex != -1) {
      final session = _sessions[sessionIndex];
      if (!session.participants.contains(userId) && 
          session.participants.length < session.maxParticipants) {
        final updatedParticipants = [...session.participants, userId];
        _sessions[sessionIndex] = StudySession(
          id: session.id,
          title: session.title,
          subject: session.subject,
          description: session.description,
          startTime: session.startTime,
          endTime: session.endTime,
          latitude: session.latitude,
          longitude: session.longitude,
          locationName: session.locationName,
          participants: updatedParticipants,
          createdBy: session.createdBy,
          type: session.type,
          maxParticipants: session.maxParticipants,
          isEcoFriendly: session.isEcoFriendly,
          ecoPointsReward: session.ecoPointsReward,
          materials: session.materials,
        );
        notifyListeners();
      }
    }
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Mock data for demo
  void loadMockSessions() {
    _sessions = [
      StudySession(
        id: 'session1',
        title: 'Sustainable Chemistry Study',
        subject: 'Chemistry',
        description: 'Green chemistry principles and eco-friendly reactions',
        startTime: DateTime.now().add(Duration(hours: 2)),
        endTime: DateTime.now().add(Duration(hours: 4)),
        latitude: 37.7749,
        longitude: -122.4194,
        locationName: 'Central Park - Under the Oak Tree',
        participants: ['user2'],
        createdBy: 'user2',
        type: SessionType.outdoor,
        maxParticipants: 4,
        isEcoFriendly: true,
        ecoPointsReward: 25,
        materials: ['Digital Chemistry Notes', 'Eco Lab Manual PDF'],
      ),
      StudySession(
        id: 'session2',
        title: 'Virtual Biology Discussion',
        subject: 'Biology',
        description: 'Ecosystem conservation and biodiversity',
        startTime: DateTime.now().add(Duration(hours: 1)),
        endTime: DateTime.now().add(Duration(hours: 2, minutes: 30)),
        latitude: 37.7849,
        longitude: -122.4094,
        locationName: 'Online Meeting Room',
        participants: ['user3'],
        createdBy: 'user3',
        type: SessionType.virtual,
        maxParticipants: 6,
        isEcoFriendly: true,
        ecoPointsReward: 30,
        materials: ['Digital Textbook', 'Conservation Videos'],
      ),
      StudySession(
        id: 'session3',
        title: 'Green Tech Innovation',
        subject: 'Computer Science',
        description: 'Sustainable software development practices',
        startTime: DateTime.now().add(Duration(hours: 3)),
        endTime: DateTime.now().add(Duration(hours: 5)),
        latitude: 37.7649,
        longitude: -122.4294,
        locationName: 'Eco Library - Study Room 2',
        participants: ['user1', 'user2'],
        createdBy: 'user1',
        type: SessionType.library,
        maxParticipants: 5,
        isEcoFriendly: true,
        ecoPointsReward: 20,
        materials: ['Green Coding Guidelines', 'Energy-Efficient Algorithms'],
      ),
    ];
    notifyListeners();
  }
}