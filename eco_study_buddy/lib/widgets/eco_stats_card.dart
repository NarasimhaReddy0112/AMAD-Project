import 'package:flutter/material.dart';
import '../utils/eco_colors.dart';

class EcoStatsCard extends StatelessWidget {
  const EcoStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [EcoColors.primaryGreen.withOpacity(0.1), EcoColors.lightGreen.withOpacity(0.1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.eco, color: EcoColors.primaryGreen),
                SizedBox(width: 8),
                Text(
                  'Today\'s Eco Impact',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: EcoColors.textPrimary,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  icon: Icons.cloud_off,
                  value: '2.4kg',
                  label: 'CO₂ Saved',
                  color: EcoColors.success,
                ),
                _buildStatItem(
                  icon: Icons.forest,
                  value: '12',
                  label: 'Trees Helped',
                  color: EcoColors.lightGreen,
                ),
                _buildStatItem(
                  icon: Icons.people,
                  value: '8',
                  label: 'Students Connected',
                  color: EcoColors.primaryGreen,
                ),
              ],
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
                  Icon(Icons.lightbulb, color: EcoColors.success, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Digital studying saves 50g CO₂ per hour vs paper!',
                      style: TextStyle(
                        fontSize: 12,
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
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: EcoColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: EcoColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}