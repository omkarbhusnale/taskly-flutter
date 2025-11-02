/// User Model
/// 
/// This file defines the User data model.
/// A User represents the current app user with their profile information.
/// 
/// Properties:
/// - id: Unique identifier for the user
/// - name: User's full name
/// - email: User's email address
/// - avatarUrl: Optional URL to user's profile picture
/// - createdAt: When the user account was created
library;

/// User class representing the app user's profile
class User {
  /// Unique identifier for this user
  final String id;
  
  /// User's full name
  final String name;
  
  /// User's email address
  final String email;
  
  /// Optional URL to user's profile avatar/picture
  final String? avatarUrl;
  
  /// Timestamp when the user profile was created
  final DateTime createdAt;

  /// Constructor for creating a new User instance
  User({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.createdAt,
  });

  /// Creates a copy of this user with optionally modified fields
  /// 
  /// This is useful for updating user profile - you can create a new user
  /// with some fields changed while keeping others the same.
  /// 
  /// Example:
  /// ```dart
  /// User updatedUser = currentUser.copyWith(name: "New Name");
  /// ```
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    DateTime? createdAt,
  }) {
    // Use the provided value if given, otherwise use the existing value
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Converts the User object to a JSON map
  /// 
  /// This is used for saving user data to local storage (SharedPreferences)
  /// which requires data to be in a JSON-serializable format.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatarUrl': avatarUrl,
      // Convert DateTime to ISO 8601 string format (e.g., "2024-01-15T10:30:00.000")
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Creates a User object from a JSON map
  /// 
  /// This is used when loading user data from local storage.
  /// It parses the JSON data and reconstructs the User object.
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      // Parse ISO 8601 string back to DateTime
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
