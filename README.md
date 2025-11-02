# Taskly - Flutter Task Management Mobile Application

A comprehensive task management mobile application built with Flutter. This app helps users organize, track, and manage their tasks efficiently with an intuitive user interface.

## 📱 Features

- **User Profile Management**: Create and edit user profiles
- **Onboarding Experience**: Guided introduction for first-time users
- **Task Management**: Create, edit, delete, and view tasks
- **Task Filtering**: Filter tasks by status (All, Pending, In Progress, Completed)
- **Visual Statistics**: Beautiful charts and statistics for task overview
- **Priority System**: Assign priorities (Low, Medium, High) to tasks
- **Status Tracking**: Track task status (Pending, In Progress, Completed)
- **Due Date Management**: Set and view task due dates
- **Local Storage**: All data persists locally using SharedPreferences

## 🏗️ Project Structure

```
lib/
├── main.dart               # App entry point and routing
├── models/                 # Data models
│   ├── task.dart           # Task model and enums
│   └── user.dart           # User model
├── services/               # Data services
│   ├── task_service.dart   # Task data operations
│   └── user_service.dart   # User data operations
├── screens/                # App screens/pages
│   ├── onboarding_screen.dart
│   ├── profile_setting_screen.dart
│   ├── home_screen.dart
│   ├── add_edit_task_screen.dart
│   └── task_details_screen.dart
└── widgets/               # Reusable UI components
    ├── task_card.dart
    ├── stats_card.dart
    └── chart.dart
```

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK**: Version 3.9.2 or higher
  - Download from: https://flutter.dev/docs/get-started/install
- **Dart SDK**: Included with Flutter
- **Android Studio** or **VS Code**: For development
- **Android SDK**: For Android development
- **Xcode**: For iOS development (macOS only)

### Verify Installation

Run these commands to verify your setup:

```bash
flutter --version
flutter doctor
```

The `flutter doctor` command will show what's installed and what might be missing.

## 🚀 Getting Started

### Step 1: Clone or Download the Project

If you have the project files, navigate to the project directory:

```bash
cd taskly
```

### Step 2: Install Dependencies

Flutter packages are defined in `pubspec.yaml`. Install them using:

```bash
flutter pub get
```

This will install the following dependencies:
- `shared_preferences`: For local data storage
- `fl_chart`: For beautiful charts and graphs
- `intl`: For date formatting

### Step 3: Run the App

#### For Android:
```bash
flutter run
```

Or use Android Studio:
1. Open the project in Android Studio
2. Click the "Run" button or press `Shift + F10`

#### For iOS (macOS only):
```bash
flutter run
```

Or use Xcode:
1. Open `ios/Runner.xcworkspace` in Xcode
2. Select a simulator
3. Click the "Run" button

#### For Web:
```bash
flutter run -d chrome
```

#### For Windows:
```bash
flutter run -d windows
```

### Step 4: Connect a Device or Emulator

**Android Emulator:**
1. Open Android Studio
2. Tools → Device Manager
3. Create/Start an Android Virtual Device (AVD)

**iOS Simulator (macOS only):**
1. Open Xcode
2. Xcode → Open Developer Tool → Simulator
3. Select a device (iPhone 14, etc.)

**Physical Device:**
1. Enable Developer Options on your Android device
2. Enable USB Debugging
3. Connect via USB and authorize on device

## 🔨 Building the App

### Build for Android APK

```bash
flutter build apk
```

The APK will be generated at: `build/app/outputs/flutter-apk/app-release.apk`

### Build for Android App Bundle (for Google Play)

```bash
flutter build appbundle
```

The AAB will be at: `build/app/outputs/bundle/release/app-release.aab`

### Build for iOS (macOS only)

```bash
flutter build ios
```

Then open Xcode and archive the app for distribution.

### Build for Web

```bash
flutter build web
```

Output will be in: `build/web/`

### Build for Windows

```bash
flutter build windows
```

Output will be in: `build/windows/runner/Release/`

## 📱 Running the App

### Development Mode (Hot Reload)

1. Start the app: `flutter run`
2. Make code changes
3. Press `r` in the terminal for hot reload
4. Press `R` for hot restart
5. Press `q` to quit

### Debug Mode

```bash
flutter run --debug
```

### Release Mode

```bash
flutter run --release
```

## 📚 Understanding the Code

This project is structured for beginners with detailed comments throughout. Here's what each directory contains:

### Models (`lib/models/`)
- **Purpose**: Define data structures
- **Files**: Task and User models with JSON serialization
- **See**: [lib/models/README.md](lib/models/README.md) for details

### Services (`lib/services/`)
- **Purpose**: Handle data persistence and business logic
- **Files**: TaskService and UserService for storage operations
- **See**: [lib/services/README.md](lib/services/README.md) for details

### Widgets (`lib/widgets/`)
- **Purpose**: Reusable UI components
- **Files**: TaskCard, StatsCard, and TaskChart widgets
- **See**: [lib/widgets/README.md](lib/widgets/README.md) for details

### Screens (`lib/screens/`)
- **Purpose**: Full-page screens in the app
- **Files**: Onboarding, Profile, Home, Add/Edit Task, Task Details screens
- **See**: [lib/screens/README.md](lib/screens/README.md) for details

## 🎯 Key Concepts for Beginners

### StatefulWidget vs StatelessWidget
- **StatelessWidget**: UI that doesn't change (e.g., TaskCard)
- **StatefulWidget**: UI that changes based on state (e.g., HomeScreen)

### Async/Await
- Used for operations that take time (loading data, saving to storage)
- `async` marks a function as asynchronous
- `await` waits for the operation to complete

### setState()
- Updates the UI when data changes
- Only used in StatefulWidget
- Triggers a rebuild of the widget tree

### Navigator
- Manages screen navigation
- `push()`: Go to a new screen
- `pop()`: Go back to previous screen
- `pushReplacement()`: Replace current screen

## 🛠️ Common Commands

```bash
# Check Flutter installation
flutter doctor

# Get dependencies
flutter pub get

# Clean build files
flutter clean

# Run in debug mode
flutter run

# Build APK
flutter build apk

# Analyze code
flutter analyze

# Format code
flutter format .

# Run tests
flutter test
```

## 📦 Dependencies

- **shared_preferences**: ^2.2.2 - Local storage
- **fl_chart**: ^0.66.0 - Charts and graphs
- **intl**: ^0.19.0 - Internationalization and date formatting

## 🐛 Troubleshooting

### Issue: "flutter: command not found"
**Solution**: Add Flutter to your PATH environment variable

### Issue: Gradle build fails
**Solution**: 
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Issue: iOS build fails (macOS)
**Solution**:
```bash
cd ios
pod deintegrate
pod install
cd ..
flutter clean
flutter pub get
```

### Issue: App shows blank screen
**Solution**: Check for errors in the debug console, ensure all dependencies are installed

### Issue: Hot reload not working
**Solution**: Press `R` for hot restart instead of `r` for hot reload

## 📖 Learning Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Widget Catalog](https://flutter.dev/docs/development/ui/widgets)
- [Flutter Cookbook](https://flutter.dev/docs/cookbook)

## 🤝 Contributing

This is a learning project with detailed comments. Feel free to:
1. Study the code structure
2. Modify and experiment
3. Add new features
4. Improve the UI

## 📄 License

This project is for educational purposes.

## 🎓 Next Steps

1. **Understand the Flow**: Start with `main.dart` and trace the app flow
2. **Study Models**: See how data structures are defined
3. **Explore Services**: Learn how data is saved and loaded
4. **Modify Widgets**: Try changing colors, sizes, or adding features
5. **Add Features**: Implement new functionality like search, categories, etc.

## 💡 Tips for Beginners

1. **Read Comments**: Every file has detailed comments explaining the code
2. **Experiment**: Don't be afraid to modify code and see what happens
3. **Use Hot Reload**: Make small changes and see instant results
4. **Check Documentation**: Flutter docs are excellent resources
5. **Start Small**: Understand one file at a time, don't try to understand everything at once

## 📞 Getting Help

- Check the code comments (they're beginner-friendly)
- Read the README files in each directory
- Consult Flutter documentation
- Search Stack Overflow for Flutter questions
- Join Flutter communities on Reddit or Discord

---

**Happy Coding! 🚀**
