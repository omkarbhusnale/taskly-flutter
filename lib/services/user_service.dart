/// User Service
/// 
/// This service handles all operations related to user data:
/// - Saving user profile to local storage
/// - Loading user profile from local storage
/// - Managing onboarding completion status
/// - Clearing user data
/// 
/// Uses SharedPreferences for persistent local storage.
/// User data is stored as a JSON string.
library;

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

/// Service class for managing user data persistence
class UserService {
  /// Key used to store user data in SharedPreferences
  static const String _userKey = 'current_user';
  
  /// Key used to store onboarding completion status
  static const String _onboardingKey = 'onboarding_completed';

  /// Retrieves the current user from local storage
  /// 
  /// Returns null if no user data is saved (user hasn't completed profile setup).
  /// 
  /// Process:
  /// 1. Get SharedPreferences instance
  /// 2. Read the JSON string stored under '_userKey'
  /// 3. Convert JSON string back to User object
  /// 
  /// Returns: User object if found, null otherwise
  Future<User?> getCurrentUser() async {
    // Get access to local storage
    final prefs = await SharedPreferences.getInstance();
    
    // Retrieve the user JSON string
    final userJson = prefs.getString(_userKey);
    
    // Return null if no user data exists
    if (userJson == null) return null;
    
    // Convert JSON string to User object
    // jsonDecode converts string to Map, then User.fromJson creates the object
    return User.fromJson(jsonDecode(userJson));
  }

  /// Saves user profile to local storage
  /// 
  /// This overwrites any existing user data.
  /// 
  /// Parameters:
  /// - user: The User object to save
  /// 
  /// Process:
  /// 1. Convert User object to JSON string
  /// 2. Save to SharedPreferences under '_userKey'
  Future<void> saveUser(User user) async {
    // Get access to local storage
    final prefs = await SharedPreferences.getInstance();
    
    // Convert User to JSON string and save it
    // User.toJson() returns Map, jsonEncode converts Map to String
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  /// Checks if the user has completed the onboarding process
  /// 
  /// Returns false by default if the status hasn't been set yet.
  /// 
  /// Returns: true if onboarding completed, false otherwise
  Future<bool> isOnboardingCompleted() async {
    // Get access to local storage
    final prefs = await SharedPreferences.getInstance();
    
    // Get boolean value, default to false if not set
    return prefs.getBool(_onboardingKey) ?? false;
  }

  /// Marks the onboarding process as completed or not completed
  /// 
  /// Parameters:
  /// - completed: true to mark onboarding as done, false to reset it
  /// 
  /// This is used after the user finishes the onboarding screens.
  Future<void> setOnboardingCompleted(bool completed) async {
    // Get access to local storage
    final prefs = await SharedPreferences.getInstance();
    
    // Save the onboarding completion status
    await prefs.setBool(_onboardingKey, completed);
  }

  /// Clears all user data from local storage
  /// 
  /// This removes the saved user profile but keeps other data (like tasks).
  /// Useful for logout functionality.
  Future<void> clearUser() async {
    // Get access to local storage
    final prefs = await SharedPreferences.getInstance();
    
    // Remove the user data key (user profile will be deleted)
    await prefs.remove(_userKey);
  }
}
