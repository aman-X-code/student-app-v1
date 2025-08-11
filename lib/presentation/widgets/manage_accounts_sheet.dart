import 'dart:ui';
import 'package:flutter/material.dart';
import 'student_menu_item.dart';

class ManageAccountsSheet extends StatefulWidget {
  final List<Map<String, String>> students;
  final Map<String, String> selectedStudent;
  // The onStudentSelected callback is no longer needed.

  const ManageAccountsSheet({
    super.key,
    required this.students,
    required this.selectedStudent,
  });

  @override
  State<ManageAccountsSheet> createState() => _ManageAccountsSheetState();
}

class _ManageAccountsSheetState extends State<ManageAccountsSheet> {
  void _handleRemove(Map<String, String> studentToRemove) {
    // In a real app, you would call a provider/service to remove the account
    // from your backend and local storage.
    print('Removing account: ${studentToRemove['name']}');

    // For now, we just close the sheet.
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withOpacity(0.9),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with Title and Close Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Manage Accounts',
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            Text(
              'Switch accounts or manage saved profiles.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 24),

            // List of student accounts
            ListView.separated(
              shrinkWrap: true,
              itemCount: widget.students.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final student = widget.students[index];
                return StudentMenuItem(
                  name: student['name']!,
                  studentClass: student['class']!,
                  isSelected: widget.selectedStudent == student,
                  onSelect: () {
                    // This now closes the sheet and returns the selected student.
                    Navigator.of(context).pop(student);
                  },
                  onRemove: () => _handleRemove(student),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
