import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/session_provider.dart';
import '../utils/eco_colors.dart';
import '../widgets/eco_app_bar.dart';
import '../widgets/user_profile_card.dart';
import '../widgets/session_card.dart';
import '../widgets/eco_stats_card.dart';
import 'map_screen.dart';
import 'create_session_screen.dart';
import 'auth_screen.dart';
import 'courses_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // Load mock data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().loadMockData();
      context.read<SessionProvider>().loadMockSessions();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EcoAppBar(title: 'Eco Study Buddy'),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: _selectedIndex == 0 ? _buildFAB() : null,
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return MapScreen();
      case 2:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  Widget _buildHomeTab() {
    return Consumer2<UserProvider, SessionProvider>(
      builder: (context, userProvider, sessionProvider, child) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (userProvider.currentUser != null)
                UserProfileCard(user: userProvider.currentUser!),
              SizedBox(height: 16),
              EcoStatsCard(),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Nearby Study Sessions 🌱',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: EcoColors.textPrimary,
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(() => _selectedIndex = 1),
                    child: Text('View Map'),
                  ),
                ],
              ),
              SizedBox(height: 12),
              ...sessionProvider.sessions.map((session) => 
                SessionCard(
                  session: session,
                  onJoin: () => _joinSession(session.id),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileTab() {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        final user = userProvider.currentUser;
        if (user == null) return Center(child: CircularProgressIndicator());

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: EcoColors.lightGreen,
                        child: Text(
                          user.name[0],
                          style: TextStyle(fontSize: 32, color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        user.name,
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        user.university,
                        style: TextStyle(color: EcoColors.textSecondary),
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatItem('Eco Points', user.ecoPoints.toString()),
                          _buildStatItem('Level', user.level.emoji),
                          _buildStatItem('CO₂ Saved', '${user.carbonSaved}g'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: Icon(Icons.school, color: EcoColors.primaryGreen),
                  title: Text('Unlocked Courses'),
                  subtitle: Text('2 courses available: ${user.subjects.take(2).join(', ')}'),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CoursesScreen()),
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.book, color: EcoColors.primaryGreen),
                  title: Text('Study Subjects'),
                  subtitle: Text(user.subjects.join(', ')),
                ),
              ),
              SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: Icon(Icons.logout, color: EcoColors.error),
                  title: Text('Logout'),
                  subtitle: Text('Sign out of your account'),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () => _logout(context),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: EcoColors.primaryGreen,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: EcoColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) => setState(() => _selectedIndex = index),
      backgroundColor: EcoColors.surface,
      selectedItemColor: EcoColors.primaryGreen,
      unselectedItemColor: EcoColors.textLight,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.map),
          label: 'Map',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }

  Widget _buildFAB() {
    return FloatingActionButton.extended(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => CreateSessionScreen()),
      ),
      icon: Icon(Icons.add),
      label: Text('Create Session'),
      backgroundColor: EcoColors.lightGreen,
    );
  }

  void _joinSession(String sessionId) {
    final userProvider = context.read<UserProvider>();
    final sessionProvider = context.read<SessionProvider>();
    
    if (userProvider.currentUser != null) {
      sessionProvider.joinSession(sessionId, userProvider.currentUser!.id);
      userProvider.updateEcoPoints(10); // Reward for joining
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Joined session! +10 eco points 🌱'),
          backgroundColor: EcoColors.success,
        ),
      );
    }
  }

  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => AuthScreen()),
                (route) => false,
              );
            },
            child: Text('Logout'),
            style: ElevatedButton.styleFrom(backgroundColor: EcoColors.error),
          ),
        ],
      ),
    );
  }
}