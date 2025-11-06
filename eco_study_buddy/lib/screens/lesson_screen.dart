import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../utils/eco_colors.dart';
import '../widgets/eco_app_bar.dart';

class LessonScreen extends StatefulWidget {
  final Lesson lesson;
  final int lessonNumber;

  const LessonScreen({super.key, required this.lesson, required this.lessonNumber});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  List<bool> taskCompletions = [];

  @override
  void initState() {
    super.initState();
    taskCompletions = widget.lesson.tasks.map((task) => task.isCompleted).toList();
  }

  @override
  Widget build(BuildContext context) {
    double progress = taskCompletions.where((completed) => completed).length / taskCompletions.length;

    return Scaffold(
      appBar: EcoAppBar(title: 'Lesson ${widget.lessonNumber}'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLessonHeader(),
            _buildProgressSection(progress),
            _buildContentSection(),
            _buildTasksSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildLessonHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: EcoColors.ecoGradient,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.lesson.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Lesson ${widget.lessonNumber}',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection(double progress) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Lesson Progress',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: EcoColors.textPrimary,
                    ),
                  ),
                  Text(
                    '${(progress * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: EcoColors.primaryGreen,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: EcoColors.lightGreen.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation(EcoColors.primaryGreen),
                minHeight: 8,
              ),
              SizedBox(height: 8),
              Text(
                '${taskCompletions.where((completed) => completed).length} of ${taskCompletions.length} tasks completed',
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

  Widget _buildContentSection() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.book, color: EcoColors.primaryGreen),
                  SizedBox(width: 8),
                  Text(
                    'Lesson Content',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: EcoColors.textPrimary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                widget.lesson.content,
                style: TextStyle(
                  fontSize: 16,
                  color: EcoColors.textPrimary,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: EcoColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: EcoColors.success.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.eco, color: EcoColors.success, size: 20),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Complete all tasks to earn 25 eco points! 🌱',
                        style: TextStyle(
                          fontSize: 14,
                          color: EcoColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTasksSection() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tasks to Complete',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: EcoColors.textPrimary,
            ),
          ),
          SizedBox(height: 16),
          ...widget.lesson.tasks.asMap().entries.map((entry) {
            int index = entry.key;
            Task task = entry.value;
            return _buildTaskCard(task, index);
          }).toList(),
          SizedBox(height: 20),
          if (taskCompletions.every((completed) => completed))
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Lesson completed! +25 eco points 🌱'),
                      backgroundColor: EcoColors.success,
                    ),
                  );
                  Navigator.pop(context);
                },
                icon: Icon(Icons.check_circle),
                label: Text('Complete Lesson'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: EcoColors.success,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(Task task, int index) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: CheckboxListTile(
        value: taskCompletions[index],
        onChanged: (value) {
          setState(() {
            taskCompletions[index] = value ?? false;
          });
        },
        title: Text(
          task.title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: EcoColors.textPrimary,
            decoration: taskCompletions[index] ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          task.description,
          style: TextStyle(
            color: EcoColors.textSecondary,
            decoration: taskCompletions[index] ? TextDecoration.lineThrough : null,
          ),
        ),
        activeColor: EcoColors.primaryGreen,
        secondary: taskCompletions[index]
            ? Icon(Icons.eco, color: EcoColors.success)
            : Icon(Icons.radio_button_unchecked, color: EcoColors.textLight),
      ),
    );
  }
}