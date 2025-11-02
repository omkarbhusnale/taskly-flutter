# Screens Directory

This directory contains the main screen widgets (pages) that users navigate between in the application. Each screen represents a full page in the app.

## Files

### `onboarding_screen.dart`
The first screen users see when opening the app for the first time.

**Features:**
- Multi-page introduction with swipeable pages
- 3 onboarding pages explaining app features
- "Skip" button to skip onboarding
- "Next" button to navigate between pages
- Page indicators showing current page
- Automatically navigates to profile setup or home after completion

**Flow:**
1. User opens app → OnboardingScreen shown
2. User swipes through 3 pages or clicks "Next"
3. On "Get Started" → Completes onboarding and navigates
4. If user exists → HomeScreen
5. If no user → ProfileSettingScreen

**Onboarding Pages:**
1. Welcome page (blue theme)
2. Progress tracking (purple theme)
3. Priority features (orange theme)

### `profile_setting_screen.dart`
Screen for creating/editing user profile information.

**Features:**
- Form with name and email fields
- Avatar placeholder (future: photo upload)
- Form validation
- Save button with loading state
- Can be accessed from onboarding or home screen

**Props:**
- `isOnboarding`: Boolean indicating if shown during onboarding

**Validation:**
- Name: Required, cannot be empty
- Email: Required, must contain "@" symbol

**Usage:**
- Shown after onboarding if user doesn't exist
- Accessible from home screen profile icon

### `add_edit_task_screen.dart`
Screen for creating new tasks or editing existing tasks.

**Features:**
- Form fields: Title, Description, Category (optional)
- Date picker for due date
- Priority selection chips (Low, Medium, High)
- Status selection chips (Pending, In Progress, Completed)
- Validation for required fields
- Shows "Create Task" or "Update Task" based on context

**Props:**
- `task`: Optional Task object (if provided, edits existing task)

**Form Fields:**
- **Title**: Required text field
- **Description**: Multi-line text field (optional)
- **Category**: Optional text field for grouping
- **Due Date**: Date picker (defaults to tomorrow)
- **Priority**: Visual chip selection (defaults to Medium)
- **Status**: Visual chip selection (defaults to Pending)

**Flow:**
1. User fills form → Clicks save
2. Task validated → Saved to storage
3. Navigation back with success message

### `task_details_screen.dart`
Screen showing detailed information about a single task.

**Features:**
- Displays all task information
- Edit button (navigates to AddEditTaskScreen)
- Delete button with confirmation dialog
- Formatted date displays
- Color-coded status and priority badges

**Props:**
- `task`: Required Task object to display

**Sections:**
- Task title and status/priority badges
- Description (if available)
- Details section:
  - Due date
  - Category (if set)
  - Created date
  - Completed date (if completed)

**Actions:**
- **Edit**: Opens AddEditTaskScreen with task data pre-filled
- **Delete**: Shows confirmation dialog, then deletes task

### `home_screen.dart`
The main screen of the application showing the task list and statistics.

**Features:**
- Personalized greeting with user name
- Statistics cards (Total, Completed, In Progress, Pending)
- Task overview chart (pie chart and priority distribution)
- Filterable task list (All, Pending, In Progress, Completed)
- Pull-to-refresh functionality
- Floating action button to add new tasks
- Profile icon to access settings

**State Management:**
- Manages list of tasks
- Loading state while fetching data
- Filter state for task list

**Key Methods:**
- `_loadData()`: Loads tasks and user data from services
- `_filteredTasks`: Getter that returns filtered task list
- `_getTaskCountByStatus()`: Counts tasks by status

**Components Used:**
- StatsCard widgets (4 cards)
- TaskChart widget
- TaskCard widgets (for each task)
- CustomScrollView for scrollable content

**Navigation:**
- Tap task card → TaskDetailsScreen
- FAB button → AddEditTaskScreen
- Profile icon → ProfileSettingScreen

## Screen Navigation Flow

```
InitialScreen
  ↓ (first time)
OnboardingScreen
  ↓ (complete)
ProfileSettingScreen
  ↓
HomeScreen
  ├─→ AddEditTaskScreen (create)
  ├─→ TaskDetailsScreen
  │     └─→ AddEditTaskScreen (edit)
  └─→ ProfileSettingScreen
```

## Best Practices

1. **State Management**: Each screen manages its own state
2. **Async Operations**: All data loading is done with async/await
3. **Loading States**: Shows loading indicators while fetching data
4. **Error Handling**: Try-catch blocks for error scenarios
5. **Navigation**: Uses Navigator for screen transitions
6. **Lifecycle**: Checks `mounted` before setState after async operations

## Purpose

Screens provide:
1. **User Interface**: Complete pages users interact with
2. **Navigation**: Flow between different parts of the app
3. **Data Display**: Show data loaded from services
4. **User Input**: Forms and interactions
5. **State Management**: Handle UI state changes

