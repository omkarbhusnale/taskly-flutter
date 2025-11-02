/// StatsCard Widget
/// 
/// This widget displays a statistic card with:
/// - An icon representing the stat
/// - A count/number value
/// - A title label
/// - A gradient background
/// 
/// Used on the home screen to show task statistics like:
/// - Total Tasks
/// - Completed Tasks
/// - In Progress Tasks
/// - Pending Tasks
/// 
/// Usage:
/// ```dart
/// StatsCard(
///   title: 'Total Tasks',
///   count: 10,
///   icon: Icons.list_alt,
///   color: Colors.blue,
/// )
/// ```

import 'package:flutter/material.dart';

/// Widget that displays a statistic in a colorful card
class StatsCard extends StatelessWidget {
  /// Title label for the statistic (e.g., "Total Tasks")
  final String title;
  
  /// The numeric value to display (e.g., count of tasks)
  final int count;
  
  /// Icon to display on the card
  final IconData icon;
  
  /// Color theme for the card (affects gradient and icon color)
  final Color color;

  const StatsCard({
    super.key,
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
  });

  /// Builds the widget tree for the stats card
  /// 
  /// The card features:
  /// - A gradient background using the provided color
  /// - An icon in the top-left
  /// - The count in a semi-transparent container in the top-right
  /// - The title at the bottom
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3, // Shadow depth for 3D effect
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10), // Rounded corners
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          // Gradient background from top-left to bottom-right
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withValues(alpha: 1.0), // Start color (slightly transparent)
              color.withValues(alpha: 0.8), // End color (more transparent)
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Top row with icon and count
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Icon displayed in white
                Icon(
                  icon,
                  color: Colors.white,
                  size: 36,
                ),
                // Count displayed in a semi-transparent white container
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.3), // Semi-transparent white
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    count.toString(), // Convert number to string
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Title text at the bottom
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
