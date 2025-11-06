class Course {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final List<Lesson> lessons;
  final int completedLessons;
  final String category;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.lessons,
    this.completedLessons = 0,
    required this.category,
  });

  double get progress => lessons.isEmpty ? 0.0 : completedLessons / lessons.length;
}

class Lesson {
  final String id;
  final String title;
  final String content;
  final List<Task> tasks;
  final bool isCompleted;

  Lesson({
    required this.id,
    required this.title,
    required this.content,
    required this.tasks,
    this.isCompleted = false,
  });
}

class Task {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
  });
}