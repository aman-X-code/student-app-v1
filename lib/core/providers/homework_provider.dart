import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- Data Model for Homework Attachment ---
class HomeworkAttachment {
  final String id;
  final String name;
  final String type; // 'pdf', 'doc', 'image', 'video', etc.
  final String url;
  final int? sizeInBytes;

  HomeworkAttachment({
    required this.id,
    required this.name,
    required this.type,
    required this.url,
    this.sizeInBytes,
  });

  String get fileExtension {
    return name.split('.').last.toLowerCase();
  }

  String get formattedSize {
    if (sizeInBytes == null) return '';
    if (sizeInBytes! < 1024) {
      return '${sizeInBytes}B';
    }
    if (sizeInBytes! < 1024 * 1024) {
      return '${(sizeInBytes! / 1024).toStringAsFixed(1)}KB';
    }
    return '${(sizeInBytes! / (1024 * 1024)).toStringAsFixed(1)}MB';
  }
}

// --- Data Model for Homework (Moved here for better organization) ---
class HomeworkAssignment {
  final String id;
  final String subject;
  final String title;
  final String description;
  final DateTime dueDate;
  final List<HomeworkAttachment> attachments;
  bool isCompleted;

  HomeworkAssignment({
    required this.id,
    required this.subject,
    required this.title,
    required this.description,
    required this.dueDate,
    this.attachments = const [],
    this.isCompleted = false,
  });

  bool get hasAttachments => attachments.isNotEmpty;
}

// 1. The State Notifier class
class HomeworkNotifier extends StateNotifier<List<HomeworkAssignment>> {
  // Initialize it with the mock data
  HomeworkNotifier() : super(_initialHomeworkData);

  // Method to toggle the completion status of a homework item
  void toggleCompletion(String homeworkId) {
    state = [
      for (final homework in state)
        if (homework.id == homeworkId)
          HomeworkAssignment(
            id: homework.id,
            subject: homework.subject,
            title: homework.title,
            description: homework.description,
            dueDate: homework.dueDate,
            attachments: homework.attachments,
            isCompleted: !homework.isCompleted,
          )
        else
          homework,
    ];
  }
}

// 2. The Provider
final homeworkProvider =
    StateNotifierProvider<HomeworkNotifier, List<HomeworkAssignment>>((ref) {
  return HomeworkNotifier();
});

// 3. Initial Mock Data (the single source of truth with corrected subject names)
final List<HomeworkAssignment> _initialHomeworkData = [
  HomeworkAssignment(
    id: 'm1',
    subject: 'Mathematics',
    title: 'Algebra Equations',
    description: 'Solve exercises on page 55.',
    dueDate: DateTime(2025, 8, 22),
    attachments: [
      HomeworkAttachment(
        id: 'att1',
        name: 'algebra_exercises.pdf',
        type: 'pdf',
        url: 'https://example.com/algebra_exercises.pdf',
        sizeInBytes: 2048576, // 2MB
      ),
    ],
  ),
  HomeworkAssignment(
    id: 'h1',
    subject: 'History',
    title: 'Essay on Ancient Rome',
    description: 'Write a 500-word essay.',
    dueDate: DateTime(2025, 8, 22),
    isCompleted: true,
    attachments: [
      HomeworkAttachment(
        id: 'att2',
        name: 'rome_guidelines.docx',
        type: 'doc',
        url: 'https://example.com/rome_guidelines.docx',
        sizeInBytes: 512000, // 500KB
      ),
      HomeworkAttachment(
        id: 'att3',
        name: 'rome_map.jpg',
        type: 'image',
        url: 'https://example.com/rome_map.jpg',
        sizeInBytes: 1024000, // 1MB
      ),
    ],
  ),
  HomeworkAssignment(
    id: 'p1',
    subject: 'Physics',
    title: 'Lab Report',
    description: 'Submit the report on gravity.',
    dueDate: DateTime(2025, 8, 21),
    attachments: [
      HomeworkAttachment(
        id: 'att4',
        name: 'lab_template.pdf',
        type: 'pdf',
        url: 'https://example.com/lab_template.pdf',
        sizeInBytes: 1536000, // 1.5MB
      ),
    ],
  ),
  HomeworkAssignment(
      id: 'b1',
      subject: 'Biology',
      title: 'Cell Diagram',
      description: 'Draw and label a plant cell.',
      dueDate: DateTime(2025, 8, 20)),
  HomeworkAssignment(
      id: 'm2',
      subject: 'Mathematics',
      title: 'Geometry Proofs',
      description: 'Complete the worksheet.',
      dueDate: DateTime(2025, 8, 19)),
  HomeworkAssignment(
      id: 's1',
      subject: 'Spanish',
      title: 'Verb Conjugation',
      description: 'Practice present tense.',
      dueDate: DateTime(2025, 8, 18)),
  HomeworkAssignment(
      id: 'p2',
      subject: 'Physics',
      title: 'Newton\'s Laws',
      description: 'Read Chapter 3.',
      dueDate: DateTime(2025, 8, 17)),
  HomeworkAssignment(
      id: 'p3',
      subject: 'Physics',
      title: 'Older Physics Task',
      description: 'Review notes.',
      dueDate: DateTime(2025, 8, 15)),
];
