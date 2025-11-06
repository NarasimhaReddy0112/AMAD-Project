import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../utils/eco_colors.dart';
import '../widgets/eco_app_bar.dart';
import 'lesson_screen.dart';

class CourseDetailScreen extends StatelessWidget {
  final Course course;

  const CourseDetailScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EcoAppBar(title: course.title),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCourseHeader(),
            _buildProgressSection(),
            _buildLessonsSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: EcoColors.leafGradient,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  course.category == 'Biology' ? Icons.biotech : Icons.eco,
                  size: 40,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.title,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      course.description,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Builder(
            builder: (context) => ElevatedButton.icon(
              onPressed: () => _startCourse(context),
            icon: Icon(Icons.play_arrow),
            label: Text('Start Course'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: EcoColors.primaryGreen,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Progress',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: EcoColors.textPrimary,
                ),
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: course.progress,
                      backgroundColor: EcoColors.lightGreen.withOpacity(0.2),
                      valueColor: AlwaysStoppedAnimation(EcoColors.primaryGreen),
                      minHeight: 8,
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    '${(course.progress * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: EcoColors.primaryGreen,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                '${course.completedLessons} of ${course.lessons.length} lessons completed',
                style: TextStyle(
                  fontSize: 14,
                  color: EcoColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLessonsSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Course Lessons',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: EcoColors.textPrimary,
            ),
          ),
          SizedBox(height: 16),
          ...course.lessons.asMap().entries.map((entry) {
            int index = entry.key;
            Lesson lesson = entry.value;
            bool isCompleted = index < course.completedLessons;
            bool isLocked = index > course.completedLessons;
            
            return _buildLessonCard(context, lesson, index + 1, isCompleted, isLocked);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildLessonCard(BuildContext context, Lesson lesson, int number, bool isCompleted, bool isLocked) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isCompleted 
              ? EcoColors.success 
              : isLocked 
                  ? EcoColors.textLight 
                  : EcoColors.primaryGreen,
          child: isCompleted
              ? Icon(Icons.check, color: Colors.white)
              : isLocked
                  ? Icon(Icons.lock, color: Colors.white)
                  : Text('$number', style: TextStyle(color: Colors.white)),
        ),
        title: Text(
          lesson.title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isLocked ? EcoColors.textLight : EcoColors.textPrimary,
          ),
        ),
        subtitle: Text(
          lesson.content,
          style: TextStyle(
            color: isLocked ? EcoColors.textLight : EcoColors.textSecondary,
          ),
        ),
        trailing: isLocked 
            ? null 
            : Icon(Icons.arrow_forward_ios, color: EcoColors.primaryGreen),
        onTap: isLocked 
            ? null 
            : () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LessonScreen(lesson: lesson, lessonNumber: number),
                ),
              ),
      ),
    );
  }

  void _startCourse(BuildContext context) {
    if (course.lessons.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LessonScreen(lesson: course.lessons.first, lessonNumber: 1),
        ),
      );
    }
  }
}