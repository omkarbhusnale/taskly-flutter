/// Task Service
/// 
/// This service handles all operations related to tasks:
/// - Saving tasks to local storage
/// - Loading tasks from local storage
/// - Deleting tasks
/// - Filtering tasks by status or priority
/// 
/// Uses SharedPreferences for persistent local storage.
/// Tasks are stored as JSON strings in a list.
library;

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

/// Service class for managing task data persistence
class TaskService {
  /// Key used to store tasks in SharedPreferences
  /// This is like a "file name" in the storage system
  static const String _tasksKey = 'tasks';

  /// Retrieves all tasks from local storage
  /// 
  /// Returns an empty list if no tasks are saved.
  /// 
  /// Process:
  /// 1. Get SharedPreferences instance (access to local storage)
  /// 2. Read the list of JSON strings stored under '_tasksKey'
  /// 3. Convert each JSON string back to a Task object
  /// 
  /// Returns: List of Task objects
  Future<List<Task>> getAllTasks() async {
    // Get access to local storage
    final prefs = await SharedPreferences.getInstance();
    
    // Retrieve the list of task JSON strings (returns empty list if null)
    final tasksJson = prefs.getStringList(_tasksKey) ?? [];
    
    // Convert each JSON string to a Task object
    // jsonDecode converts string to Map, then Task.fromJson creates the object
    return tasksJson.map((json) => Task.fromJson(jsonDecode(json))).toList();
  }

  /// Saves a task to local storage
  /// 
  /// If a task with the same ID already exists, it will be updated.
  /// Otherwise, a new task will be added.
  /// 
  /// Parameters:
  /// - task: The Task object to save
  /// 
  /// Process:
  /// 1. Load all existing tasks
  /// 2. Check if task with same ID exists
  /// 3. If exists: replace it, else: add new task
  /// 4. Save updated list back to storage
  Future<void> saveTask(Task task) async {
    // Get all existing tasks
    final tasks = await getAllTasks();
    
    // Find the index of task with same ID (if it exists)
    final existingIndex = tasks.indexWhere((t) => t.id == task.id);
    
    if (existingIndex >= 0) {
      // Task exists - update it
      tasks[existingIndex] = task;
    } else {
      // Task doesn't exist - add new one
      tasks.add(task);
    }
    
    // Save the updated list
    await _saveTasks(tasks);
  }

  /// Deletes a task from local storage
  /// 
  /// Parameters:
  /// - taskId: The unique ID of the task to delete
  /// 
  /// Process:
  /// 1. Load all tasks
  /// 2. Remove the task with matching ID
  /// 3. Save the updated list back to storage
  Future<void> deleteTask(String taskId) async {
    // Get all existing tasks
    final tasks = await getAllTasks();
    
    // Remove task with matching ID
    tasks.removeWhere((t) => t.id == taskId);
    
    // Save the updated list (without the deleted task)
    await _saveTasks(tasks);
  }

  /// Private helper method to save the list of tasks to storage
  /// 
  /// Converts each Task object to JSON string and stores the list.
  /// 
  /// Parameters:
  /// - tasks: List of Task objects to save
  /// 
  /// Process:
  /// 1. Convert each Task to JSON string using jsonEncode
  /// 2. Store the list of strings in SharedPreferences
  Future<void> _saveTasks(List<Task> tasks) async {
    // Get access to local storage
    final prefs = await SharedPreferences.getInstance();
    
    // Convert each task to JSON string
    // Task.toJson() returns Map, jsonEncode converts Map to String
    final tasksJson = tasks.map((task) => jsonEncode(task.toJson())).toList();
    
    // Save the list of JSON strings to storage
    await prefs.setStringList(_tasksKey, tasksJson);
  }

  /// Gets all tasks filtered by a specific status
  /// 
  /// Parameters:
  /// - status: The TaskStatus to filter by (pending, inProgress, completed)
  /// 
  /// Returns: List of tasks that match the specified status
  Future<List<Task>> getTasksByStatus(TaskStatus status) async {
    // Get all tasks
    final tasks = await getAllTasks();
    
    // Filter to only include tasks with matching status
    return tasks.where((task) => task.status == status).toList();
  }

  /// Gets all tasks filtered by a specific priority
  /// 
  /// Parameters:
  /// - priority: The TaskPriority to filter by (low, medium, high)
  /// 
  /// Returns: List of tasks that match the specified priority
  Future<List<Task>> getTasksByPriority(TaskPriority priority) async {
    // Get all tasks
    final tasks = await getAllTasks();
    
    // Filter to only include tasks with matching priority
    return tasks.where((task) => task.priority == priority).toList();
  }
}
