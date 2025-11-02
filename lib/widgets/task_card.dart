/// TaskCard Widget
/// 
/// This widget displays a single task in a card format.
/// It shows task information including title, description, status, priority, and due date.
/// The card is tappable to view details and has an optional delete button.
/// 
/// Usage:
/// ```dart
/// TaskCard(
///   task: myTask,
///   onTap: () => navigateToDetails(),
///   onDelete: () => deleteTask(),
/// )
/// ```

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';

/// Widget that displays a task as a card
class TaskCard extends StatelessWidget {
  /// The task data to display
  final Task task;
  
  /// Callback function called when the card is tapped
  final VoidCallback onTap;
  
  /// Optional callback function for deleting the task
  final VoidCallback? onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    this.onDelete,
  });

  /// Returns the color associated with the task's priority level
  /// 
  /// - High priority: Red
  /// - Medium priority: Orange
  /// - Low priority: Green
  Color _getPriorityColor() {
    switch (task.priority) {
      case TaskPriority.high:
        return Colors.red;
      case TaskPriority.medium:
        return Colors.orange;
      case TaskPriority.low:
        return Colors.green;
    }
  }

  /// Returns the color associated with the task's status
  /// 
  /// - Pending: Grey
  /// - In Progress: Blue
  /// - Completed: Green
  Color _getStatusColor() {
    switch (task.status) {
      case TaskStatus.pending:
        return Colors.grey;
      case TaskStatus.inProgress:
        return Colors.blue;
      case TaskStatus.completed:
        return Colors.green;
    }
  }

  /// Returns a human-readable string for the task status
  String _getStatusText() {
    switch (task.status) {
      case TaskStatus.pending:
        return 'Pending';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.completed:
        return 'Completed';
    }
  }

  /// Returns the appropriate icon for the task's priority level
  /// 
  /// - High: priority_high icon (↑)
  /// - Medium: remove icon (-)
  /// - Low: arrow_downward icon (↓)
  IconData _getPriorityIcon() {
    switch (task.priority) {
      case TaskPriority.high:
        return Icons.priority_high;
      case TaskPriority.medium:
        return Icons.remove;
      case TaskPriority.low:
        return Icons.arrow_downward;
    }
  }

  /// Builds the widget tree for the task card
  /// 
  /// The card displays:
  /// - Task title (with optional delete button)
  /// - Task description (if available)
  /// - Status badge
  /// - Priority badge with icon
  /// - Due date
  @override
  Widget build(BuildContext context) {
    return Card(
      // Margin around the card for spacing
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2, // Shadow depth
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        // Border colored based on priority
        side: BorderSide(
          color: _getPriorityColor().withOpacity(0.3),
          width: 2,
        ),
      ),
      // InkWell provides ripple effect when tapped
      child: InkWell(
        onTap: onTap, // Navigate to task details when tapped
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title row with optional delete button
              Row(
                children: [
                  Expanded(
                    // Task title - takes available space
                    child: Text(
                      task.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2, // Limit to 2 lines
                      overflow: TextOverflow.ellipsis, // Show "..." if too long
                    ),
                  ),
                  // Delete button (only shown if onDelete callback is provided)
                  if (onDelete != null)
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      color: Colors.red,
                      onPressed: onDelete,
                    ),
                ],
              ),
              // Description (only shown if not empty)
              if (task.description.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  task.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2, // Limit to 2 lines
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 12),
              // Bottom row with status, priority, and due date
              Row(
                children: [
                  // Status badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      // Light background color matching status
                      color: _getStatusColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _getStatusText(),
                      style: TextStyle(
                        color: _getStatusColor(),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Priority badge with icon
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      // Light background color matching priority
                      color: _getPriorityColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Priority icon
                        Icon(
                          _getPriorityIcon(),
                          size: 14,
                          color: _getPriorityColor(),
                        ),
                        const SizedBox(width: 4),
                        // Priority text (e.g., "HIGH")
                        Text(
                          task.priority.toString().split('.').last.toUpperCase(),
                          style: TextStyle(
                            color: _getPriorityColor(),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(), // Push due date to the right
                  // Calendar icon
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  // Due date formatted as "MMM dd, yyyy" (e.g., "Jan 15, 2024")
                  Text(
                    DateFormat('MMM dd, yyyy').format(task.dueDate),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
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
}
