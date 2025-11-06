import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../utils/eco_colors.dart';
import '../widgets/eco_app_bar.dart';
import 'course_detail_screen.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = _getMockCourses();

    return Scaffold(
      appBar: EcoAppBar(title: 'Unlocked Courses'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '🎓 Your Learning Journey',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: EcoColors.textPrimary,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '2 courses unlocked for sustainable learning',
              style: TextStyle(
                fontSize: 16,
                color: EcoColors.textSecondary,
              ),
            ),
            SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  return _buildCourseCard(context, courses[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseCard(BuildContext context, Course course) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseDetailScreen(course: course),
          ),
        ),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: EcoColors.lightGreen.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      course.category == 'Biology' ? Icons.biotech : Icons.eco,
                      size: 30,
                      color: EcoColors.primaryGreen,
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
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: EcoColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          course.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: EcoColors.textSecondary,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Progress: ${(course.progress * 100).toInt()}%',
                          style: TextStyle(
                            fontSize: 12,
                            color: EcoColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: 4),
                        LinearProgressIndicator(
                          value: course.progress,
                          backgroundColor: EcoColors.lightGreen.withOpacity(0.2),
                          valueColor: AlwaysStoppedAnimation(EcoColors.primaryGreen),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 16),
                  Text(
                    '${course.completedLessons}/${course.lessons.length} lessons',
                    style: TextStyle(
                      fontSize: 12,
                      color: EcoColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Course> _getMockCourses() {
    return [
      Course(
        id: '1',
        title: 'Environmental Biology',
        description: 'Learn about ecosystems, biodiversity, and conservation',
        imageUrl: '',
        category: 'Biology',
        completedLessons: 2,
        lessons: [
          Lesson(
            id: '1',
            title: 'Introduction to Ecosystems',
            content: 'Understanding the basics of ecological systems',
            tasks: [
              Task(id: '1', title: 'Read Chapter 1', description: 'Basic ecosystem concepts'),
              Task(id: '2', title: 'Watch Video', description: 'Ecosystem interactions'),
              Task(id: '3', title: 'Quiz', description: 'Test your knowledge'),
            ],
          ),
          Lesson(
            id: '2',
            title: 'Biodiversity Conservation',
            content: 'Protecting species and habitats',
            tasks: [
              Task(id: '1', title: 'Case Study', description: 'Endangered species'),
              Task(id: '2', title: 'Discussion', description: 'Conservation strategies'),
            ],
          ),
          Lesson(
            id: '3',
            title: 'Climate Change Impact',
            content: 'How climate affects ecosystems',
            tasks: [
              Task(id: '1', title: 'Research', description: 'Climate data analysis'),
              Task(id: '2', title: 'Report', description: 'Impact assessment'),
            ],
          ),
        ],
      ),
      Course(
        id: '2',
        title: 'Sustainable Living',
        description: 'Practical approaches to eco-friendly lifestyle',
        imageUrl: '',
        category: 'Environmental Science',
        completedLessons: 1,
        lessons: [
          Lesson(
            id: '1',
            title: 'Reduce, Reuse, Recycle',
            content: 'The 3 Rs of sustainability',
            tasks: [
              Task(id: '1', title: 'Audit', description: 'Home waste assessment'),
              Task(id: '2', title: 'Plan', description: 'Reduction strategy'),
            ],
          ),
          Lesson(
            id: '2',
            title: 'Energy Conservation',
            content: 'Saving energy at home and work',
            tasks: [
              Task(id: '1', title: 'Calculate', description: 'Energy usage'),
              Task(id: '2', title: 'Implement', description: 'Conservation measures'),
            ],
          ),
          Lesson(
            id: '3',
            title: 'Green Transportation',
            content: 'Eco-friendly travel options',
            tasks: [
              Task(id: '1', title: 'Compare', description: 'Transport carbon footprints'),
              Task(id: '2', title: 'Plan', description: 'Sustainable commute'),
            ],
          ),
        ],
      ),
    ];
  }
}