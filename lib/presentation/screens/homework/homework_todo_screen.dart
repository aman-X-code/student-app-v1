import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:collection/collection.dart';
import 'package:student_app/core/router/app_router.dart';
import 'package:student_app/core/utils/subject_helper.dart';
import 'package:student_app/presentation/widgets/homework_todo_item.dart';
import 'package:student_app/core/providers/homework_provider.dart';

enum HomeworkFilter { all, toDo, completed }

class HomeworkTodoScreen extends ConsumerStatefulWidget {
  final String? filterBySubject;

  const HomeworkTodoScreen({super.key, this.filterBySubject});

  @override
  ConsumerState<HomeworkTodoScreen> createState() => _HomeworkTodoScreenState();
}

class _HomeworkTodoScreenState extends ConsumerState<HomeworkTodoScreen> {
  HomeworkFilter _selectedFilter = HomeworkFilter.all;

  DateTime _normalizeDate(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, dateTime.day);
  }

  String _formatDateHeader(DateTime date) {
    final now = _normalizeDate(DateTime(2025, 8, 22));
    if (date == now) return 'Today';
    if (date == now.subtract(const Duration(days: 1))) return 'Yesterday';
    return DateFormat('EEEE, d MMM').format(date);
  }

  // --- NEW: Helper to build the empty state UI ---
  Widget _buildEmptyState() {
    final theme = Theme.of(context);
    String title;
    String subtitle;
    IconData icon;

    if (widget.filterBySubject != null) {
      if (_selectedFilter == HomeworkFilter.completed) {
        title = 'No Completed Work';
        subtitle =
            'You haven\'t marked any homework as "completed" for ${widget.filterBySubject}.';
        icon = Icons.history_rounded;
      } else {
        title = 'All Done!';
        subtitle =
            'You have no pending homework for ${widget.filterBySubject}.';
        icon = Icons.check_circle_outline_rounded;
      }
    } else {
      title = 'You\'re All Caught Up!';
      subtitle = 'There is no homework assigned for the last 5 days.';
      icon = Icons.school_outlined;
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: theme.colorScheme.primary.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 24),
            Text(title,
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = _normalizeDate(DateTime(2025, 8, 22));
    final fiveDaysAgo = today.subtract(const Duration(days: 4));

    final allHomework = ref.watch(homeworkProvider);

    final filteredHomework = allHomework.where((hw) {
      bool statusMatch = true;
      if (widget.filterBySubject != null) {
        if (_selectedFilter == HomeworkFilter.toDo) {
          statusMatch = !hw.isCompleted;
        } else if (_selectedFilter == HomeworkFilter.completed) {
          statusMatch = hw.isCompleted;
        }
      }
      final isRecent =
          widget.filterBySubject != null || !hw.dueDate.isBefore(fiveDaysAgo);
      final subjectMatch = widget.filterBySubject == null ||
          hw.subject.toUpperCase() == widget.filterBySubject!.toUpperCase();
      return statusMatch && isRecent && subjectMatch;
    }).toList();

    final groupedHomework = groupBy(
      filteredHomework,
      (HomeworkAssignment assignment) => _normalizeDate(assignment.dueDate),
    );

    final sortedDates = groupedHomework.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(widget.filterBySubject ?? 'Homework'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          if (widget.filterBySubject == null)
            IconButton(
              icon: const Icon(Icons.filter_list_rounded),
              tooltip: 'Filter by Subject',
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.homeworkSubjects);
              },
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (widget.filterBySubject != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
                child: _CustomFilterControl(
                  selectedFilter: _selectedFilter,
                  onFilterChanged: (filter) {
                    setState(() {
                      _selectedFilter = filter;
                    });
                  },
                ),
              ),
            Expanded(
              // --- NEW: Show empty state or the list ---
              child: sortedDates.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      physics: const ClampingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      itemCount: sortedDates.length,
                      itemBuilder: (context, index) {
                        final date = sortedDates[index];
                        final assignmentsForDay = groupedHomework[date]!;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: 8.0, bottom: 8.0),
                              child: Text(
                                _formatDateHeader(date),
                                style: theme.textTheme.titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            ...assignmentsForDay.map((assignment) {
                              return HomeworkTodoItem(
                                assignment: assignment,
                                subjectColor:
                                    SubjectHelper.getStyle(assignment.subject)
                                        .color,
                                onChanged: (bool? value) {
                                  ref
                                      .read(homeworkProvider.notifier)
                                      .toggleCompletion(assignment.id);
                                },
                              );
                            }),
                          ],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomFilterControl extends StatelessWidget {
  final HomeworkFilter selectedFilter;
  final ValueChanged<HomeworkFilter> onFilterChanged;

  const _CustomFilterControl({
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .surfaceContainerHighest
            .withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildFilterChip(context, HomeworkFilter.all, 'All'),
          _buildFilterChip(context, HomeworkFilter.toDo, 'To Do'),
          _buildFilterChip(context, HomeworkFilter.completed, 'Completed'),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
      BuildContext context, HomeworkFilter filter, String text) {
    final bool isSelected = selectedFilter == filter;
    final theme = Theme.of(context);

    return Expanded(
      child: GestureDetector(
        onTap: () => onFilterChanged(filter),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          decoration: BoxDecoration(
            color: isSelected ? theme.colorScheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected
                  ? theme.colorScheme.onPrimary
                  : theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ),
      ),
    );
  }
}
