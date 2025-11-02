/// Main Entry Point
/// 
/// This is the starting point of the Flutter application.
/// It sets up the app theme, routing, and determines which screen to show first.
/// 
/// Flow:
/// 1. App starts -> InitialScreen checks onboarding status
/// 2. If onboarding not completed -> Show OnboardingScreen
/// 3. If onboarding completed but no user -> Show ProfileSettingScreen
/// 4. If user exists -> Show HomeScreen
library;

import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'services/user_service.dart';

/// Main function - Entry point of the application
/// 
/// This function is called when the app starts.
/// It creates and runs the MyApp widget.
void main() {
  runApp(const MyApp());
}

/// Root widget of the application
/// 
/// This widget sets up the MaterialApp with:
/// - App title
/// - Theme configuration (colors, styles)
/// - Initial screen routing
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  /// Builds the MaterialApp widget tree
  /// 
  /// MaterialApp is the root widget that provides:
  /// - Navigation
  /// - Theme
  /// - Localization
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taskly', // App name shown in system UI
      debugShowCheckedModeBanner: false, // Hide debug banner in top-right
      theme: ThemeData(
        // Color scheme generated from blue seed color
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue, // Primary color
          brightness: Brightness.light, // Light theme
        ),
        useMaterial3: true, // Use Material Design 3
        // AppBar styling
        appBarTheme: const AppBarTheme(
          centerTitle: false, // Title aligned left (not centered)
          elevation: 0, // No shadow
        ),
        // Card styling for all cards in the app
        cardTheme: CardThemeData(
          elevation: 2, // Shadow depth
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12), // Rounded corners
          ),
        ),
      ),
      // Initial screen - will decide which screen to show
      home: const InitialScreen(),
    );
  }
}

/// Initial Screen Widget
/// 
/// This screen determines which screen to show when the app starts:
/// - Shows loading indicator while checking status
/// - Shows OnboardingScreen if onboarding not completed
/// - Shows HomeScreen if onboarding completed and user exists
class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

/// State class for InitialScreen
class _InitialScreenState extends State<InitialScreen> {
  /// Loading state - true while checking onboarding status
  bool _isLoading = true;
  
  /// Whether onboarding has been completed
  bool _onboardingCompleted = false;

  /// Called when this widget is first created
  /// 
  /// Checks the onboarding status from local storage
  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  /// Checks if onboarding has been completed and if user exists
  /// 
  /// Process:
  /// 1. Get UserService instance
  /// 2. Check if onboarding is marked as completed
  /// 3. Check if user profile exists
  /// 4. Update state to show appropriate screen
  Future<void> _checkOnboardingStatus() async {
    final userService = UserService();
    
    // Check if user has completed onboarding
    final completed = await userService.isOnboardingCompleted();
    
    // Check if user profile exists
    final user = await userService.getCurrentUser();

    // Update UI state (only if widget is still mounted)
    if (mounted) {
      setState(() {
        // Onboarding is complete if flag is set AND user exists
        _onboardingCompleted = completed && user != null;
        _isLoading = false; // Stop showing loading indicator
      });
    }
  }

  /// Builds the widget tree
  /// 
  /// Shows:
  /// - Loading indicator while checking status
  /// - OnboardingScreen if not completed
  /// - HomeScreen if completed
  @override
  Widget build(BuildContext context) {
    // Show loading indicator while checking
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(), // Spinning loading circle
        ),
      );
    }

    // Show appropriate screen based on onboarding status
    return _onboardingCompleted 
        ? const HomeScreen() // User has completed setup
        : const OnboardingScreen(); // User needs to complete onboarding
  }
}
