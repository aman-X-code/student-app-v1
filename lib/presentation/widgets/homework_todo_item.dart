import 'package:flutter/material.dart';
import 'package:student_app/core/providers/homework_provider.dart';
import 'homework_attachment_widget.dart';

class HomeworkTodoItem extends StatelessWidget {
  final HomeworkAssignment assignment;
  final Color subjectColor;
  final ValueChanged<bool?> onChanged;

  const HomeworkTodoItem({
    super.key,
    required this.assignment,
    required this.subjectColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCompleted = assignment.isCompleted;
    final textColor = isCompleted
        ? theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.5)
        : theme.textTheme.bodyMedium?.color;

    // --- NEW: Fading Effect ---
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      opacity: isCompleted ? 0.6 : 1.0,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Checkbox(
                value: isCompleted,
                onChanged: onChanged,
                activeColor: subjectColor,
              ),
            ),
            Container(
              width: 3,
              height: assignment.hasAttachments ? 100 : 70,
              color: subjectColor,
              margin: const EdgeInsets.symmetric(horizontal: 12.0),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: subjectColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      assignment.subject.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    assignment.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      decoration:
                          isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    assignment.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: textColor,
                      decoration:
                          isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  // Add attachment widget
                  HomeworkAttachmentWidget(
                    attachments: assignment.attachments,
                    isCompleted: isCompleted,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
