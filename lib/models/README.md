# Models Directory

This directory contains the data models (classes) that represent the core data structures used throughout the application.

## Files

### `task.dart`
Contains the **Task** model and related enums.

**Task Model:**
- Represents a single task with properties like title, description, due date, priority, status, etc.
- Includes methods for:
  - `copyWith()`: Creates a modified copy of a task
  - `toJson()`: Converts task to JSON format for storage
  - `fromJson()`: Creates a task from JSON data

**Enums:**
- `TaskPriority`: low, medium, high
- `TaskStatus`: pending, inProgress, completed

**Usage Example:**
```dart
final task = Task(
  id: '123',
  title: 'Complete project',
  description: 'Finish the Flutter project',
  dueDate: DateTime.now().add(Duration(days: 7)),
  priority: TaskPriority.high,
  status: TaskStatus.pending,
  createdAt: DateTime.now(),
);
```

### `user.dart`
Contains the **User** model.

**User Model:**
- Represents the app user's profile information
- Properties: id, name, email, avatarUrl, createdAt
- Includes methods for:
  - `copyWith()`: Creates a modified copy of user
  - `toJson()`: Converts user to JSON format for storage
  - `fromJson()`: Creates a user from JSON data

**Usage Example:**
```dart
final user = User(
  id: 'user123',
  name: 'John Doe',
  email: 'john@example.com',
  createdAt: DateTime.now(),
);
```

## Purpose

Models are the blueprint for your data. They:
1. Define what properties each entity has
2. Provide methods to convert data to/from JSON (for storage)
3. Ensure type safety throughout the app
4. Make the code more maintainable and easier to understand

