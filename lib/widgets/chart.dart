// This file contains the TaskChart widget that displays visual representations
// of task data including pie charts and statistics.

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/task.dart';

/// TaskChart Widget
/// 
/// This widget displays task statistics in a visual format:
/// - A pie chart showing task status distribution (Pending, In Progress, Completed)
/// - Priority distribution cards showing counts for High, Medium, and Low priority tasks
/// 
/// Usage:
/// ```dart
/// TaskChart(tasks: taskList)
/// ```
class TaskChart extends StatelessWidget {
  /// List of tasks to analyze and display in the chart
  final List<Task> tasks;

  const TaskChart({super.key, required this.tasks});

  /// Counts tasks by their status (Pending, In Progress, Completed)
  /// 
  /// Returns a map where:
  /// - Key: TaskStatus enum value
  /// - Value: Count of tasks with that status
  Map<TaskStatus, int> _getStatusCounts() {
    // Initialize a map with all status types set to 0
    final counts = <TaskStatus, int>{
      TaskStatus.pending: 0,
      TaskStatus.inProgress: 0,
      TaskStatus.completed: 0,
    };
    
    // Count each task by its status
    for (var task in tasks) {
      counts[task.status] = (counts[task.status] ?? 0) + 1;
    }
    return counts;
  }

  /// Counts tasks by their priority (Low, Medium, High)
  /// 
  /// Returns a map where:
  /// - Key: TaskPriority enum value
  /// - Value: Count of tasks with that priority
  Map<TaskPriority, int> _getPriorityCounts() {
    // Initialize a map with all priority types set to 0
    final counts = <TaskPriority, int>{
      TaskPriority.low: 0,
      TaskPriority.medium: 0,
      TaskPriority.high: 0,
    };
    
    // Count each task by its priority
    for (var task in tasks) {
      counts[task.priority] = (counts[task.priority] ?? 0) + 1;
    }
    return counts;
  }

  /// Creates pie chart sections for status distribution
  /// 
  /// Each section represents a task status:
  /// - Grey: Pending tasks
  /// - Blue: In Progress tasks
  /// - Green: Completed tasks
  /// 
  /// The size of each section is proportional to the percentage of tasks
  /// with that status.
  List<PieChartSectionData> _getStatusSections() {
    final statusCounts = _getStatusCounts();
    final total = tasks.length;
    
    // Return empty list if no tasks
    if (total == 0) return [];

    // Colors for each status type
    final colors = [
      Colors.grey,    // Pending
      Colors.orange,    // In Progress
      Colors.green,   // Completed
    ];

    // Create a pie chart section for each task status
    return [
      for (var i = 0; i < TaskStatus.values.length; i++)
        PieChartSectionData(
          // Value is the count of tasks with this status
          value: statusCounts[TaskStatus.values[i]]?.toDouble() ?? 0,
          // Title shows the percentage (e.g., "50%")
          title: '${((statusCounts[TaskStatus.values[i]] ?? 0) / total * 100).toStringAsFixed(0)}%',
          color: colors[i],
          radius: 80, // Size of the pie chart
          titleStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
    ];
  }

  /// Builds the main widget tree for the chart
  /// 
  /// Displays:
  /// 1. Empty state if no tasks
  /// 2. Pie chart with legend for status distribution
  /// 3. Priority distribution cards
  @override
  Widget build(BuildContext context) {
    // Show empty state if there are no tasks
    if (tasks.isEmpty) {
      return Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          height: 300,
          padding: const EdgeInsets.all(24),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.bar_chart, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'No tasks to display',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Get counts for status and priority
    final statusCounts = _getStatusCounts();
    final priorityCounts = _getPriorityCounts();

    // Main card container for all chart content
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title for the chart section
            const Text(
              'Task Analytics',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 50),
            // Status Chart Section - Using Column layout to prevent overlapping
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Pie Chart centered above the legend
                SizedBox(
                  height: 200,
                  child: Center(
                    child: PieChart(
                      PieChartData(
                        sections: _getStatusSections(),
                        sectionsSpace: 2, // Space between pie sections
                        centerSpaceRadius: 50, // Size of empty center (donut hole)
                        pieTouchData: PieTouchData(enabled: false), // Disable touch interactions
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                // Legend items displayed horizontally below the chart
                // Wrap Row in SizedBox to provide bounded width constraints
                SizedBox(
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Flexible(
                        child: _buildLegendItem('Pending', Colors.redAccent, statusCounts[TaskStatus.pending] ?? 0),
                      ),
                      Flexible(
                        child: _buildLegendItem('In Progress', Colors.orange, statusCounts[TaskStatus.inProgress] ?? 0),
                      ),
                      Flexible(
                        child: _buildLegendItem('Completed', Colors.green, statusCounts[TaskStatus.completed] ?? 0),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            // Priority Distribution Section
            const Text(
              'Priority Distribution',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            // Priority cards displayed in a row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildPriorityItem('High', Colors.red, priorityCounts[TaskPriority.high] ?? 0),
                _buildPriorityItem('Medium', Colors.orange, priorityCounts[TaskPriority.medium] ?? 0),
                _buildPriorityItem('Low', Colors.green, priorityCounts[TaskPriority.low] ?? 0),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Builds a legend item for the pie chart
  /// 
  /// Shows:
  /// - A colored circle indicating the status color
  /// - The status label
  /// - The count of tasks with that status
  /// 
  /// Designed for horizontal layout in a Row
  Widget _buildLegendItem(String label, Color color, int count) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Colored circle indicator
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 6),
        // Status label
        Text(
          label,
          style: const TextStyle(fontSize: 12),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 2),
        // Task count
        Text(
          count.toString(),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  /// Builds a priority distribution card
  /// 
  /// Displays:
  /// - The count of tasks with this priority (large number)
  /// - The priority label (High/Medium/Low)
  /// - Color-coded background matching the priority
  Widget _buildPriorityItem(String label, Color color, int count) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            // Light background color - using withOpacity for compatibility
            // Note: withOpacity is deprecated but widely supported
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // Priority count (large number)
              Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              // Priority label
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
