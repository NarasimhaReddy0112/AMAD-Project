import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/session_provider.dart';
import '../utils/eco_colors.dart';
import '../widgets/session_card.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<SessionProvider>(
        builder: (context, sessionProvider, child) {
          return Column(
            children: [
              // Map placeholder with eco-friendly design
              Expanded(
                flex: 2,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: EcoColors.leafGradient,
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.map,
                              size: 80,
                              color: Colors.white.withOpacity(0.8),
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Interactive Map',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Find eco-friendly study spots nearby',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Mock location pins
                      Positioned(
                        top: 100,
                        left: 100,
                        child: _buildLocationPin('🌳', 'Park Study'),
                      ),
                      Positioned(
                        top: 150,
                        right: 80,
                        child: _buildLocationPin('📚', 'Library'),
                      ),
                      Positioned(
                        bottom: 100,
                        left: 150,
                        child: _buildLocationPin('💻', 'Virtual'),
                      ),
                    ],
                  ),
                ),
              ),
              // Sessions list
              Expanded(
                flex: 1,
                child: Container(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nearby Sessions',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: EcoColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 12),
                      Expanded(
                        child: ListView.builder(
                          itemCount: sessionProvider.sessions.length,
                          itemBuilder: (context, index) {
                            final session = sessionProvider.sessions[index];
                            return SessionCard(
                              session: session,
                              onJoin: () => _joinSession(context, session.id),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLocationPin(String emoji, String label) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Text(emoji, style: TextStyle(fontSize: 20)),
        ),
        SizedBox(height: 4),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: EcoColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  void _joinSession(BuildContext context, String sessionId) {
    // Join session logic would go here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Joined session! 🌱'),
        backgroundColor: EcoColors.success,
      ),
    );
  }
}