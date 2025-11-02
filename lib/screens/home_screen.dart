import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_service.dart';
import '../services/user_service.dart';
import '../widgets/task_card.dart';
import '../widgets/stats_card.dart';
import '../widgets/chart.dart';
import 'add_edit_task_screen.dart';
import 'task_details_screen.dart';
import 'profile_setting_screen.dart';

// Home Screen
/// This screen is shown to the user when they log in.
/// It is the main screen of the app.
/// It shows the user's tasks and allows them to add, edit, and delete tasks.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

/// State class for HomeScreen
/// This state class is used to manage the state of the HomeScreen.
/// It is used to manage the state of the TaskService, UserService, tasks, user name, loading state, and filter status.
class _HomeScreenState extends State<HomeScreen> {
  final TaskService _taskService = TaskService();
  final UserService _userService = UserService();
  List<Task> _tasks = [];
  String? _userName;
  bool _isLoading = true;
  String _filterStatus = 'all'; // all, pending, inProgress, completed

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final tasks = await _taskService.getAllTasks();
      final user = await _userService.getCurrentUser();

      if (mounted) {
        setState(() {
          _tasks = tasks;
          _userName = user?.name;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  /// Getter for filtered tasks
  /// This getter is used to get the filtered tasks based on the filter status.
  List<Task> get _filteredTasks {
    if (_filterStatus == 'all') return _tasks;
    if (_filterStatus == 'pending') {
      return _tasks.where((t) => t.status == TaskStatus.pending).toList();
    }
    if (_filterStatus == 'inProgress') {
      return _tasks.where((t) => t.status == TaskStatus.inProgress).toList();
    }
    if (_filterStatus == 'completed') {
      return _tasks.where((t) => t.status == TaskStatus.completed).toList();
    }
    return _tasks;
  }

  int _getTaskCountByStatus(TaskStatus status) {
    return _tasks.where((t) => t.status == status).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: _loadData,
                child: CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      expandedHeight: 120,
                      floating: false,
                      pinned: true,
                      elevation: 0,
                      backgroundColor: Colors.blue,
                      flexibleSpace: FlexibleSpaceBar(
                        title: Text(
                          'Hello, ${_userName ?? 'User'}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        titlePadding: const EdgeInsets.only(
                          left: 16,
                          bottom: 16,
                        ),
                      ),
                      actions: [
                        IconButton(
                          icon: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 32,
                          ),
                          onPressed: () async {
                            final result = await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ProfileSettingScreen(),
                              ),
                            );
                            if (result == true) {
                              _loadData();
                            }
                          },
                        ),
                      ],
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: StatsCard(
                                    title: 'Total Tasks',
                                    count: _tasks.length,
                                    icon: Icons.list_alt,
                                    color: Colors.indigo,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: StatsCard(
                                    title: 'Completed',
                                    count: _getTaskCountByStatus(
                                      TaskStatus.completed,
                                    ),
                                    icon: Icons.check_circle_outline,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: StatsCard(
                                    title: 'In Progress',
                                    count: _getTaskCountByStatus(
                                      TaskStatus.inProgress,
                                    ),
                                    icon: Icons.hourglass_empty,
                                    color: Colors.orange,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: StatsCard(
                                    title: 'Pending',
                                    count: _getTaskCountByStatus(
                                      TaskStatus.pending,
                                    ),
                                    icon: Icons.pending,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            TaskChart(tasks: _tasks),
                            const SizedBox(height: 24),

                            // Tasks Section - Filters and Tasks List
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Tasks',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                DropdownButton<String>(
                                  value: _filterStatus,
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'all',
                                      child: Text('All'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'pending',
                                      child: Text('Pending'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'inProgress',
                                      child: Text('In Progress'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'completed',
                                      child: Text('Completed'),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    setState(() {
                                      _filterStatus = value ?? 'all';
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (_filteredTasks.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.task_alt,
                                size: 80,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No tasks found',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final task = _filteredTasks[index];
                          return TaskCard(
                            task: task,
                            onTap: () async {
                              final result = await Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      TaskDetailsScreen(task: task),
                                ),
                              );
                              if (result == true) {
                                _loadData();
                              }
                            },
                            onDelete: () async {
                              // Ensure we have a valid context before showing dialog
                              if (!mounted) return;

                              // Show confirmation dialog before deleting
                              final confirmed = await showDialog<bool>(
                                context: context,
                                barrierDismissible:
                                    false, // Prevent dismissing by tapping outside
                                builder: (dialogContext) => AlertDialog(
                                  title: const Text('Delete Task'),
                                  content: Text(
                                    'Are you sure you want to delete "${task.title}"?',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(
                                        dialogContext,
                                      ).pop(false),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.of(dialogContext).pop(true),
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.red,
                                      ),
                                      child: const Text(
                                        'Delete',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );

                              // Only delete if user confirmed and widget is still mounted
                              if (confirmed == true && mounted) {
                                await _taskService.deleteTask(task.id);
                                _loadData();

                                // Show success message
                                if (mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Task deleted successfully!',
                                      ),
                                      backgroundColor: Colors.red,
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                }
                              }
                            },
                          );
                        }, childCount: _filteredTasks.length),
                      ),

                    SliverToBoxAdapter(child: SizedBox(height: 80)),
                  ],
                ),
              ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddEditTaskScreen()),
          );
          if (result == true) {
            _loadData();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      ),
    );
  }
}
