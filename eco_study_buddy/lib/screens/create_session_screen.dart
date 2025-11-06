import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/session_provider.dart';
import '../providers/user_provider.dart';
import '../models/study_session_model.dart';
import '../utils/eco_colors.dart';
import '../widgets/eco_app_bar.dart';

class CreateSessionScreen extends StatefulWidget {
  const CreateSessionScreen({super.key});

  @override
  State<CreateSessionScreen> createState() => _CreateSessionScreenState();
}

class _CreateSessionScreenState extends State<CreateSessionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  
  String _selectedSubject = 'Biology';
  SessionType _selectedType = SessionType.outdoor;
  DateTime _selectedDate = DateTime.now().add(Duration(hours: 1));
  int _maxParticipants = 4;

  final List<String> _subjects = [
    'Biology', 'Chemistry', 'Physics', 'Mathematics', 
    'Computer Science', 'Environmental Science', 'Psychology'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EcoAppBar(title: 'Create Eco Session'),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildEcoTip(),
              SizedBox(height: 24),
              _buildTextField(
                controller: _titleController,
                label: 'Session Title',
                hint: 'e.g., Sustainable Chemistry Study',
                icon: Icons.title,
              ),
              SizedBox(height: 16),
              _buildSubjectDropdown(),
              SizedBox(height: 16),
              _buildTextField(
                controller: _descriptionController,
                label: 'Description',
                hint: 'What will you study together?',
                icon: Icons.description,
                maxLines: 3,
              ),
              SizedBox(height: 16),
              _buildSessionTypeSelector(),
              SizedBox(height: 16),
              _buildTextField(
                controller: _locationController,
                label: 'Location',
                hint: 'Where will you meet?',
                icon: Icons.location_on,
              ),
              SizedBox(height: 16),
              _buildDateTimePicker(),
              SizedBox(height: 16),
              _buildParticipantsSlider(),
              SizedBox(height: 32),
              _buildCreateButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEcoTip() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: EcoColors.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: EcoColors.success.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.eco, color: EcoColors.success),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Eco-Friendly Study Tips',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: EcoColors.textPrimary,
                  ),
                ),
                Text(
                  'Choose outdoor or virtual sessions to reduce carbon footprint!',
                  style: TextStyle(
                    fontSize: 12,
                    color: EcoColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: EcoColors.primaryGreen),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: EcoColors.primaryGreen),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $label';
        }
        return null;
      },
    );
  }

  Widget _buildSubjectDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedSubject,
      decoration: InputDecoration(
        labelText: 'Subject',
        prefixIcon: Icon(Icons.book, color: EcoColors.primaryGreen),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      items: _subjects.map((subject) {
        return DropdownMenuItem(
          value: subject,
          child: Text(subject),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedSubject = value!;
        });
      },
    );
  }

  Widget _buildSessionTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Session Type',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: EcoColors.textPrimary,
          ),
        ),
        SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: SessionType.values.map((type) {
            final isSelected = _selectedType == type;
            return FilterChip(
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(type.icon),
                  SizedBox(width: 4),
                  Text(type.displayName),
                  if (type.ecoBonus > 0) ...[
                    SizedBox(width: 4),
                    Text(
                      '+${type.ecoBonus}',
                      style: TextStyle(
                        fontSize: 10,
                        color: EcoColors.success,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedType = type;
                });
              },
              selectedColor: EcoColors.lightGreen.withOpacity(0.3),
              checkmarkColor: EcoColors.primaryGreen,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDateTimePicker() {
    return ListTile(
      leading: Icon(Icons.access_time, color: EcoColors.primaryGreen),
      title: Text('Date & Time'),
      subtitle: Text(
        '${_selectedDate.day}/${_selectedDate.month} at ${_selectedDate.hour}:${_selectedDate.minute.toString().padLeft(2, '0')}',
      ),
      trailing: Icon(Icons.arrow_forward_ios),
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(Duration(days: 30)),
        );
        if (date != null) {
          final time = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.fromDateTime(_selectedDate),
          );
          if (time != null) {
            setState(() {
              _selectedDate = DateTime(
                date.year,
                date.month,
                date.day,
                time.hour,
                time.minute,
              );
            });
          }
        }
      },
    );
  }

  Widget _buildParticipantsSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Max Participants: $_maxParticipants',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: EcoColors.textPrimary,
          ),
        ),
        Slider(
          value: _maxParticipants.toDouble(),
          min: 2,
          max: 8,
          divisions: 6,
          activeColor: EcoColors.primaryGreen,
          onChanged: (value) {
            setState(() {
              _maxParticipants = value.round();
            });
          },
        ),
      ],
    );
  }

  Widget _buildCreateButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _createSession,
        icon: Icon(Icons.eco),
        label: Text('Create Eco Session'),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16),
          backgroundColor: EcoColors.primaryGreen,
        ),
      ),
    );
  }

  void _createSession() {
    if (_formKey.currentState!.validate()) {
      final userProvider = context.read<UserProvider>();
      final sessionProvider = context.read<SessionProvider>();
      
      if (userProvider.currentUser != null) {
        final session = StudySession(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: _titleController.text,
          subject: _selectedSubject,
          description: _descriptionController.text,
          startTime: _selectedDate,
          endTime: _selectedDate.add(Duration(hours: 2)),
          latitude: 37.7749, // Mock coordinates
          longitude: -122.4194,
          locationName: _locationController.text,
          participants: [userProvider.currentUser!.id],
          createdBy: userProvider.currentUser!.id,
          type: _selectedType,
          maxParticipants: _maxParticipants,
          isEcoFriendly: true,
          ecoPointsReward: _selectedType.ecoBonus,
        );

        sessionProvider.addSession(session);
        userProvider.updateEcoPoints(_selectedType.ecoBonus);

        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Eco session created! +${_selectedType.ecoBonus} points 🌱'),
            backgroundColor: EcoColors.success,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }
}