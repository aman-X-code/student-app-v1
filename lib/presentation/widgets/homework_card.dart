import 'package:flutter/material.dart';
import 'package:student_app/core/router/app_router.dart';
import 'package:student_app/core/utils/subject_helper.dart';

// This is the card for displaying a subject.
class HomeworkSubjectCard extends StatelessWidget {
  final String subject;
  final String imageAsset;
  final Color cardColor;

  const HomeworkSubjectCard({
    super.key,
    required this.subject,
    required this.imageAsset,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.brightness == Brightness.dark
        ? Colors.white.withValues(alpha: 0.9)
        : const Color(0xFF1E293B);

    return InkWell(
      onTap: () {
        // Navigate to the to-do screen, passing the subject as an argument
        Navigator.pushNamed(
          context,
          AppRouter.homework,
          arguments: {'subject': subject},
        );
      },
      borderRadius: BorderRadius.circular(24),
      child: Ink(
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: cardColor,
        ),
        child: Stack(
          children: [
            Positioned(
              top: 20,
              left: 24,
              child: Text(
                subject,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ),
            Positioned(
              right: 0,
              bottom: -10,
              child: SizedBox(
                width: 100,
                height: 100,
                child: Image.asset(
                  imageAsset,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.broken_image,
                        color: textColor.withValues(alpha: 0.2));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// This is the screen that shows the list of SUBJECTS.
class HomeworkSubjectsScreen extends StatelessWidget {
  const HomeworkSubjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Standardized subject names
    final homeworkItems = [
      {'subject': 'Mathematics'},
      {'subject': 'History'},
      {'subject': 'Physics'},
      {'subject': 'Biology'},
      {'subject': 'Spanish'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Homework'),
      ),
      body: SafeArea(
        // --- THIS IS THE FIX ---
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              color: theme.scaffoldBackgroundColor,
              padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 16.0),
              child: Text(
                '${homeworkItems.length} subjects with homework',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
                itemCount: homeworkItems.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final item = homeworkItems[index];
                  final subjectStyle =
                      SubjectHelper.getStyle(item['subject'] as String);
                  return HomeworkSubjectCard(
                    subject: item['subject'] as String,
                    imageAsset: subjectStyle.imageAsset,
                    cardColor: subjectStyle.color,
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
