import 'package:flutter/material.dart';
import '../services/user_service.dart';
import 'home_screen.dart';
import 'profile_setting_screen.dart';

// Onboarding Screen
/// This screen is shown to the user when they first open the app.
/// It is a multi-page introduction to the app features.
/// It is shown to the user when they first open the app.
/// It is a multi-page introduction to the app features.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

/// State class for OnboardingScreen 
/// This state class is used to manage the state of the OnboardingScreen.
/// It is used to manage the state of the PageController and the current page.
class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Welcome to Taskly',
      description: 'Stay organized and manage your tasks efficiently with our intuitive task management app.',
      icon: Icons.checklist_rounded,
      color: Colors.blue,
    ),
    OnboardingPage(
      title: 'Track Your Progress',
      description: 'Monitor your task completion with beautiful charts and statistics.',
      icon: Icons.analytics_rounded,
      color: Colors.purple,
    ),
    OnboardingPage(
      title: 'Prioritize Your Work',
      description: 'Set priorities and due dates to focus on what matters most.',
      icon: Icons.flag_rounded,
      color: Colors.orange,
    ),
  ];

  /// Disposes of the PageController
  /// 
  /// This method is used to dispose of the PageController.
  /// It is used to dispose of the PageController.
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  /// Navigates to the next page
  /// This method is used to navigate to the next page.
  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  /// Skips the onboarding process
  /// This method is used to skip the onboarding process.
  void _skipOnboarding() {
    _completeOnboarding();
  }

  /// Completes the onboarding process
  /// This method is used to complete the onboarding process.
  Future<void> _completeOnboarding() async {
    final userService = UserService();
    await userService.setOnboardingCompleted(true);
    
    if (mounted) {
      final user = await userService.getCurrentUser();
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => user != null
              ? const HomeScreen()
              : const ProfileSettingScreen(isOnboarding: true),
        ),
      );
    }
  }

  /// Builds the widget tree
  /// 
  /// Shows:
  /// - A safe area widget with a page view builder
  /// - A row of page indicators
  /// - A button to navigate to the next page
  /// - A button to skip the onboarding process
  /// - A button to complete the onboarding process
  /// - A button to skip the onboarding process
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    TextButton(
                      onPressed: () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: const Text('Back'),
                    )
                  else
                    const SizedBox.shrink(),
                  TextButton(
                    onPressed: _skipOnboarding,
                    child: const Text('Skip'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index]);
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => _buildPageIndicator(index == _currentPage),
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    _currentPage == _pages.length - 1 ? 'Get Started' : 'Next',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: page.color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              page.icon,
              size: 100,
              color: page.color,
            ),
          ),
          const SizedBox(height: 48),
          Text(
            page.title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Text(
            page.description,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.blue : Colors.grey[300],
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

