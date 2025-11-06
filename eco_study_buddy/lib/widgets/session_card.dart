import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/study_session_model.dart';
import '../utils/eco_colors.dart';

class SessionCard extends StatelessWidget {
  final StudySession session;
  final VoidCallback onJoin;

  const SessionCard({
    super.key,
    required this.session,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: EcoColors.lightGreen.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    session.type.icon,
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: EcoColors.textPrimary,
                        ),
                      ),
                      Text(
                        session.subject,
                        style: TextStyle(
                          fontSize: 14,
                          color: EcoColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (session.isEcoFriendly)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: EcoColors.success,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.eco, size: 12, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          '+${session.ecoPointsReward}',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              session.description,
              style: TextStyle(
                fontSize: 14,
                color: EcoColors.textLight,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: EcoColors.textSecondary),
                SizedBox(width: 4),
                Text(
                  DateFormat('MMM dd, HH:mm').format(session.startTime),
                  style: TextStyle(
                    fontSize: 12,
                    color: EcoColors.textSecondary,
                  ),
                ),
                SizedBox(width: 16),
                Icon(Icons.location_on, size: 16, color: EcoColors.textSecondary),
                SizedBox(width: 4),
                Expanded(
                  child: Text(
                    session.locationName,
                    style: TextStyle(
                      fontSize: 12,
                      color: EcoColors.textSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.people, size: 16, color: EcoColors.textSecondary),
                    SizedBox(width: 4),
                    Text(
                      '${session.participants.length}/${session.maxParticipants}',
                      style: TextStyle(
                        fontSize: 12,
                        color: EcoColors.textSecondary,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      session.type.displayName,
                      style: TextStyle(
                        fontSize: 12,
                        color: EcoColors.primaryGreen,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: session.participants.length < session.maxParticipants 
                      ? onJoin 
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: EcoColors.lightGreen,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    minimumSize: Size(0, 32),
                  ),
                  child: Text(
                    session.participants.length < session.maxParticipants 
                        ? 'Join' 
                        : 'Full',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}