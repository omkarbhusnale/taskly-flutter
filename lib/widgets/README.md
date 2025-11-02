# Widgets Directory

This directory contains reusable UI components (widgets) that are used across multiple screens in the application. Widgets are the building blocks of Flutter UI.

## Files

### `task_card.dart`
Displays a single task in a card format with visual indicators for status and priority.

**Features:**
- Shows task title, description, status, priority, and due date
- Color-coded border based on priority (red=high, orange=medium, green=low)
- Tappable to navigate to task details
- Optional delete button
- Status badge and priority badge with icons

**Props:**
- `task`: The Task object to display
- `onTap`: Callback when card is tapped
- `onDelete`: Optional callback for delete action

**Usage Example:**
```dart
TaskCard(
  task: myTask,
  onTap: () => navigateToDetails(),
  onDelete: () => deleteTask(),
)
```

### `stats_card.dart`
Displays a statistic in a colorful gradient card.

**Features:**
- Large icon representing the stat type
- Prominent count/number display
- Title label
- Gradient background based on color prop
- Used for showing task statistics (Total, Completed, In Progress, Pending)

**Props:**
- `title`: Label text (e.g., "Total Tasks")
- `count`: Numeric value to display
- `icon`: IconData to show
- `color`: Color theme for the card

**Usage Example:**
```dart
StatsCard(
  title: 'Total Tasks',
  count: 10,
  icon: Icons.list_alt,
  color: Colors.blue,
)
```

### `chart.dart`
Displays task statistics using visual charts.

**Features:**
- Pie chart showing task status distribution (Pending, In Progress, Completed)
- Legend showing count for each status
- Priority distribution cards (High, Medium, Low)
- Empty state when no tasks exist
- Color-coded sections

**Props:**
- `tasks`: List of Task objects to analyze

**Chart Sections:**
1. **Status Distribution**: Pie chart with percentages
   - Grey: Pending
   - Blue: In Progress
   - Green: Completed

2. **Priority Distribution**: Cards showing counts
   - Red: High priority
   - Orange: Medium priority
   - Green: Low priority

**Usage Example:**
```dart
TaskChart(tasks: taskList)
```

## Widget Types

### StatelessWidget vs StatefulWidget
- **TaskCard**: StatelessWidget (displays data, doesn't change)
- **StatsCard**: StatelessWidget (displays data, doesn't change)
- **TaskChart**: StatelessWidget (displays data, doesn't change)

### Best Practices
1. **Reusability**: Widgets are designed to be used multiple times
2. **Props**: Use constructor parameters to customize behavior
3. **Separation**: Widgets handle UI, not business logic
4. **Performance**: StatelessWidgets are more efficient

## Purpose

Widgets provide:
1. **Code Reusability**: Write once, use many times
2. **Consistency**: Same look and feel across the app
3. **Maintainability**: Update in one place, changes everywhere
4. **Modularity**: Break UI into smaller, manageable pieces
5. **Testability**: Easier to test individual components

## Customization

All widgets can be customized by:
- Changing constructor parameters
- Modifying colors/styles in the widget code
- Wrapping with additional widgets (e.g., Padding, Container)

