import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserProvider extends ChangeNotifier {
  StudyUser? _currentUser;
  List<StudyUser> _nearbyUsers = [];
  bool _isLoading = false;

  StudyUser? get currentUser => _currentUser;
  List<StudyUser> get nearbyUsers => _nearbyUsers;
  bool get isLoading => _isLoading;

  void setCurrentUser(StudyUser user) {
    _currentUser = user;
    notifyListeners();
  }

  void updateEcoPoints(int points) {
    if (_currentUser != null) {
      _currentUser = StudyUser(
        id: _currentUser!.id,
        name: _currentUser!.name,
        email: _currentUser!.email,
        university: _currentUser!.university,
        subjects: _currentUser!.subjects,
        latitude: _currentUser!.latitude,
        longitude: _currentUser!.longitude,
        ecoPoints: _currentUser!.ecoPoints + points,
        profileImage: _currentUser!.profileImage,
        level: _calculateLevel(_currentUser!.ecoPoints + points),
        achievements: _currentUser!.achievements,
        lastActive: DateTime.now(),
        isOnline: _currentUser!.isOnline,
        carbonSaved: _currentUser!.carbonSaved + (points * 2), // 2g CO2 per point
      );
      notifyListeners();
    }
  }

  StudyLevel _calculateLevel(int points) {
    if (points >= StudyLevel.forest.requiredPoints) return StudyLevel.forest;
    if (points >= StudyLevel.tree.requiredPoints) return StudyLevel.tree;
    if (points >= StudyLevel.sapling.requiredPoints) return StudyLevel.sapling;
    if (points >= StudyLevel.sprout.requiredPoints) return StudyLevel.sprout;
    return StudyLevel.seedling;
  }

  void setNearbyUsers(List<StudyUser> users) {
    _nearbyUsers = users;
    notifyListeners();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void createUser({required String name, required String email, required String university}) {
    _currentUser = StudyUser(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      university: university,
      subjects: ['Biology', 'Environmental Science'],
      latitude: 37.7749,
      longitude: -122.4194,
      ecoPoints: 0,
      level: StudyLevel.seedling,
      achievements: ['New Member'],
      lastActive: DateTime.now(),
      isOnline: true,
      carbonSaved: 0,
    );
    loadMockData();
  }

  // Mock data for demo
  void loadMockData() {
    _currentUser = StudyUser(
      id: 'user1',
      name: 'Eco Sarah',
      email: 'sarah@eco.com',
      university: 'Green University',
      subjects: ['Environmental Science', 'Biology'],
      latitude: 37.7749,
      longitude: -122.4194,
      ecoPoints: 250,
      level: StudyLevel.sprout,
      achievements: ['First Session', 'Eco Warrior'],
      lastActive: DateTime.now(),
      isOnline: true,
      carbonSaved: 500,
    );

    _nearbyUsers = [
      StudyUser(
        id: 'user2',
        name: 'Green Alex',
        email: 'alex@green.com',
        university: 'Eco Tech',
        subjects: ['Computer Science', 'Sustainability'],
        latitude: 37.7849,
        longitude: -122.4094,
        ecoPoints: 180,
        level: StudyLevel.seedling,
        achievements: ['Digital Native'],
        lastActive: DateTime.now().subtract(Duration(minutes: 5)),
        isOnline: true,
        carbonSaved: 360,
      ),
      StudyUser(
        id: 'user3',
        name: 'Nature Maya',
        email: 'maya@nature.com',
        university: 'Green University',
        subjects: ['Biology', 'Chemistry'],
        latitude: 37.7649,
        longitude: -122.4294,
        ecoPoints: 420,
        level: StudyLevel.sapling,
        achievements: ['Study Master', 'Carbon Saver'],
        lastActive: DateTime.now().subtract(Duration(minutes: 2)),
        isOnline: true,
        carbonSaved: 840,
      ),
    ];
    notifyListeners();
  }
}