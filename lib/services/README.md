# Services Directory

This directory contains service classes that handle data persistence and business logic. Services act as the interface between the UI and data storage.

## Files

### `task_service.dart`
Manages all task-related data operations using local storage (SharedPreferences).

**Key Methods:**
- `getAllTasks()`: Retrieves all tasks from storage
- `saveTask(Task task)`: Saves or updates a task (creates if new, updates if exists)
- `deleteTask(String taskId)`: Deletes a task by ID
- `getTasksByStatus(TaskStatus status)`: Filters tasks by status
- `getTasksByPriority(TaskPriority priority)`: Filters tasks by priority

**How it works:**
1. Tasks are stored as JSON strings in SharedPreferences
2. When saving: Task object → JSON string → Storage
3. When loading: Storage → JSON string → Task object

**Usage Example:**
```dart
final taskService = TaskService();

// Save a task
await taskService.saveTask(myTask);

// Get all tasks
final tasks = await taskService.getAllTasks();

// Delete a task
await taskService.deleteTask('task123');
```

### `user_service.dart`
Manages user profile data and onboarding status.

**Key Methods:**
- `getCurrentUser()`: Gets the current logged-in user (returns null if no user)
- `saveUser(User user)`: Saves user profile to storage
- `isOnboardingCompleted()`: Checks if user completed onboarding
- `setOnboardingCompleted(bool completed)`: Marks onboarding as complete
- `clearUser()`: Removes user data (useful for logout)

**How it works:**
1. User data is stored as a JSON string
2. Onboarding status is stored as a boolean flag
3. Both are stored in SharedPreferences with unique keys

**Usage Example:**
```dart
final userService = UserService();

// Save user
await userService.saveUser(user);

// Check if onboarding is done
final isDone = await userService.isOnboardingCompleted();

// Get current user
final user = await userService.getCurrentUser();
```

## Purpose

Services provide:
1. **Data Persistence**: Save and load data from local storage
2. **Separation of Concerns**: UI doesn't directly handle storage
3. **Reusability**: Same service can be used across multiple screens
4. **Data Validation**: Can add validation logic here
5. **Future Extensibility**: Easy to switch from local storage to API calls later

## Storage Technology

This app uses **SharedPreferences** for local storage:
- Simple key-value storage
- Data persists between app sessions
- Good for small amounts of data
- Synchronous API (but we use async/await for best practices)

## Future Enhancements

Services can be extended to:
- Connect to a backend API
- Add caching mechanisms
- Implement data synchronization
- Add offline support

