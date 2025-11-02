/// Task Model
/// 
/// This file defines the Task data model and related enums.
/// A Task represents a single task item with all its properties.
/// 
/// Properties:
/// - id: Unique identifier for the task
/// - title: Name/title of the task
/// - description: Detailed description of what needs to be done
/// - dueDate: When the task should be completed
/// - priority: Importance level (low, medium, high)
/// - status: Current state (pending, inProgress, completed)
/// - category: Optional grouping category
/// - createdAt: When the task was created
/// - completedAt: When the task was marked as completed (null if not completed)
library;

/// Task class representing a single task item
class Task {
  /// Unique identifier for this task
  final String id;
  
  /// Title or name of the task
  final String title;
  
  /// Detailed description of the task
  final String description;
  
  /// Due date for task completion
  final DateTime dueDate;
  
  /// Priority level of the task
  final TaskPriority priority;
  
  /// Current status of the task
  final TaskStatus status;
  
  /// Optional category to group tasks
  final String? category;
  
  /// Timestamp when the task was created
  final DateTime createdAt;
  
  /// Timestamp when the task was completed (null if not completed)
  final DateTime? completedAt;

  /// Constructor for creating a new Task instance
  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    required this.status,
    this.category,
    required this.createdAt,
    this.completedAt,
  });

  /// Creates a copy of this task with optionally modified fields
  /// 
  /// This is useful for updating a task - you can create a new task
  /// with some fields changed while keeping others the same.
  /// 
  /// Example:
  /// ```dart
  /// Task updatedTask = originalTask.copyWith(status: TaskStatus.completed);
  /// ```
  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? dueDate,
    TaskPriority? priority,
    TaskStatus? status,
    String? category,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    // Use the provided value if given, otherwise use the existing value
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  /// Converts the Task object to a JSON map
  /// 
  /// This is used for saving tasks to local storage (SharedPreferences)
  /// which requires data to be in a JSON-serializable format.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      // Convert DateTime to ISO 8601 string format (e.g., "2024-01-15T10:30:00.000")
      'dueDate': dueDate.toIso8601String(),
      // Convert enum to string by taking the last part after the dot (e.g., "high" from "TaskPriority.high")
      'priority': priority.toString().split('.').last,
      'status': status.toString().split('.').last,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
      // Only include completedAt if it's not null
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  /// Creates a Task object from a JSON map
  /// 
  /// This is used when loading tasks from local storage.
  /// It parses the JSON data and reconstructs the Task object.
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      // Parse ISO 8601 string back to DateTime
      dueDate: DateTime.parse(json['dueDate'] as String),
      // Find the enum value that matches the string
      priority: TaskPriority.values.firstWhere(
        (e) => e.toString().split('.').last == json['priority'],
        // Default to medium if not found
        orElse: () => TaskPriority.medium,
      ),
      status: TaskStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        // Default to pending if not found
        orElse: () => TaskStatus.pending,
      ),
      category: json['category'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      // Parse completedAt only if it exists (may be null)
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }
}

/// Priority levels for tasks
/// 
/// - low: Low priority tasks
/// - medium: Medium priority tasks (default)
/// - high: High priority tasks
enum TaskPriority { low, medium, high }

/// Status states for tasks
/// 
/// - pending: Task is not yet started
/// - inProgress: Task is currently being worked on
/// - completed: Task is finished
enum TaskStatus { pending, inProgress, completed }
