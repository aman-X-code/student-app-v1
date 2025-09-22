import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ExamCard extends StatelessWidget {
  final String examName;
  final String date;
  final String time;
  final String subject;
  final String? venue;
  final ExamStatus status;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.examName,
    required this.date,
    required this.time,
    required this.subject,
    this.venue,
    required this.status,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: isDark
              ? theme.colorScheme.surface.withValues(alpha: 0.35)
              : Colors.white.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.white.withValues(alpha: 0.2),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.15 : 0.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: _getStatusColor(status)
                    .withValues(alpha: isDark ? 0.12 : 0.08),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                border: Border(
                  bottom: BorderSide(
                    color: _getStatusColor(status)
                        .withValues(alpha: isDark ? 0.35 : 0.25),
                    width: 0.8,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      examName,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: _getStatusColor(status),
                      ),
                    ),
                  ),
                  _buildStatusChip(status),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.calendar_today,
                          size: 16,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6)),
                      const SizedBox(width: 8),
                      Text(
                        date,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.75),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.access_time,
                          size: 16,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6)),
                      const SizedBox(width: 8),
                      Text(
                        time,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.75),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.book,
                          size: 16,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6)),
                      const SizedBox(width: 8),
                      Text(
                        subject,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  if (venue != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.location_on,
                            size: 16,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.6)),
                        const SizedBox(width: 8),
                        Text(
                          venue!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.75),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(ExamStatus status) {
    String text;
    Color color;

    switch (status) {
      case ExamStatus.upcoming:
        text = 'UPCOMING';
        color = Colors.blue;
        break;
      case ExamStatus.completed:
        text = 'COMPLETED';
        color = Colors.green;
        break;
      case ExamStatus.missed:
        text = 'MISSED';
        color = Colors.red;
        break;
      case ExamStatus.inProgress:
        text = 'IN PROGRESS';
        color = Colors.orange;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Color _getStatusColor(ExamStatus status) {
    switch (status) {
      case ExamStatus.upcoming:
        return Colors.blue;
      case ExamStatus.completed:
        return Colors.green;
      case ExamStatus.missed:
        return Colors.red;
      case ExamStatus.inProgress:
        return Colors.orange;
    }
  }
}

class ResultCard extends StatelessWidget {
  final String examName;
  final String date;
  final String grade;
  final String percentage;
  final List<SubjectResult> subjectResults;
  final VoidCallback onTap;

  const ResultCard({
    super.key,
    required this.examName,
    required this.date,
    required this.grade,
    required this.percentage,
    required this.subjectResults,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: isDark
              ? theme.colorScheme.surface.withValues(alpha: 0.35)
              : Colors.white.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.white.withValues(alpha: 0.2),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.15 : 0.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: _getGradeColor(grade)
                    .withValues(alpha: isDark ? 0.12 : 0.08),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                border: Border(
                  bottom: BorderSide(
                    color: _getGradeColor(grade)
                        .withValues(alpha: isDark ? 0.35 : 0.25),
                    width: 0.8,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      examName,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: _getGradeColor(grade),
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getGradeColor(grade).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _getGradeColor(grade).withValues(alpha: 0.8),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      grade,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: _getGradeColor(grade),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.calendar_today,
                              size: 16,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.6)),
                          const SizedBox(width: 8),
                          Text(
                            date,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.75),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '$percentage%',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: _getGradeColor(grade),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...subjectResults
                      .take(2)
                      .map((subject) => _buildSubjectResult(context, subject)),
                  if (subjectResults.length > 2)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Center(
                        child: TextButton(
                          onPressed: onTap,
                          child: Text(
                            'View all ${subjectResults.length} subjects',
                            style: TextStyle(
                              color: Colors.blue.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectResult(BuildContext context, SubjectResult subject) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            subject.name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              Text(
                '${subject.marksObtained}/${subject.totalMarks}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getGradeColor(subject.grade).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  subject.grade,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: _getGradeColor(subject.grade),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'A+':
      case 'A':
        return Colors.green.shade700;
      case 'B+':
      case 'B':
        return Colors.blue.shade700;
      case 'C+':
      case 'C':
        return Colors.orange.shade700;
      case 'D+':
      case 'D':
        return Colors.deepOrange;
      case 'F':
        return Colors.red.shade700;
      default:
        return Colors.grey.shade700;
    }
  }
}

class SubjectResult {
  final String name;
  final int marksObtained;
  final int totalMarks;
  final String grade;

  SubjectResult({
    required this.name,
    required this.marksObtained,
    required this.totalMarks,
    required this.grade,
  });
}

enum ExamStatus { upcoming, inProgress, completed, missed }

class ExamsResultsScreen extends StatefulWidget {
  const ExamsResultsScreen({super.key});

  @override
  State<ExamsResultsScreen> createState() => _ExamsResultsScreenState();
}

class _ExamsResultsScreenState extends State<ExamsResultsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // --- NEW PDF DOWNLOAD FUNCTION ---
  Future<void> _downloadResultPdf(
      BuildContext context, Map<String, dynamic> result) async {
    try {
      final pdfBytes = await _generateResultPdfBytes(result);
      final directory = await getTemporaryDirectory();
      final examName = (result['name'] as String).replaceAll(' ', '_');
      final filePath = '${directory.path}/result_$examName.pdf';
      final file = File(filePath);
      await file.writeAsBytes(pdfBytes);

      final openResult = await OpenFile.open(filePath);
      if (openResult.type != ResultType.done) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(
                    'Could not open the result file: ${openResult.message}')),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to create result PDF: $e')),
        );
      }
    }
  }

  Future<Uint8List> _generateResultPdfBytes(Map<String, dynamic> result) async {
    final pdf = pw.Document();
    final examName = result['name'] as String;
    final date = result['date'] as String;
    final percentage = result['percentage'] as String;
    final grade = result['grade'] as String;
    final subjects = result['subjects'] as List<SubjectResult>;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Header(
                level: 0,
                child: pw.Text('Report Card: $examName',
                    style: pw.TextStyle(
                        fontSize: 24, fontWeight: pw.FontWeight.bold)),
              ),
              pw.SizedBox(height: 20),
              pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text('Date: $date'),
                    pw.Text('Overall: $percentage% ($grade)',
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                  ]),
              pw.SizedBox(height: 20),
              pw.Text('Subject-wise Performance',
                  style: pw.TextStyle(
                      fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 10),
              pw.TableHelper.fromTextArray(
                headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                headerDecoration:
                    const pw.BoxDecoration(color: PdfColors.grey300),
                cellAlignment: pw.Alignment.center,
                data: <List<String>>[
                  <String>['Subject', 'Marks', 'Grade'],
                  ...subjects.map((sub) => [
                        sub.name,
                        '${sub.marksObtained}/${sub.totalMarks}',
                        sub.grade,
                      ]),
                ],
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    // Sample exams data
    final exams = [
      {
        'name': 'Mid-Term Mathematics Exam',
        'date': '15 May 2025',
        'time': '09:00 - 11:00',
        'subject': 'Mathematics',
        'venue': 'Room 101',
        'status': ExamStatus.upcoming,
      },
      {
        'name': 'Physics Practical Assessment',
        'date': '18 May 2025',
        'time': '13:30 - 15:30',
        'subject': 'Physics',
        'venue': 'Science Lab',
        'status': ExamStatus.upcoming,
      },
      {
        'name': 'English Literature Essay',
        'date': '10 May 2025',
        'time': '10:00 - 12:00',
        'subject': 'English',
        'venue': 'Room 205',
        'status': ExamStatus.completed,
      },
    ];

    // Sample results data
    final results = [
      {
        'name': 'First Term Assessment',
        'date': 'April 2025',
        'grade': 'A',
        'percentage': '92.5',
        'subjects': [
          SubjectResult(
              name: 'Mathematics',
              marksObtained: 95,
              totalMarks: 100,
              grade: 'A+'),
          SubjectResult(
              name: 'Science', marksObtained: 88, totalMarks: 100, grade: 'A'),
          SubjectResult(
              name: 'English', marksObtained: 92, totalMarks: 100, grade: 'A'),
          SubjectResult(
              name: 'Social Studies',
              marksObtained: 85,
              totalMarks: 100,
              grade: 'B+'),
          SubjectResult(
              name: 'Hindi', marksObtained: 90, totalMarks: 100, grade: 'A'),
        ],
      },
      {
        'name': 'Unit Test 2',
        'date': 'March 2025',
        'grade': 'B+',
        'percentage': '87.2',
        'subjects': [
          SubjectResult(
              name: 'Mathematics',
              marksObtained: 82,
              totalMarks: 100,
              grade: 'B+'),
          SubjectResult(
              name: 'Science', marksObtained: 90, totalMarks: 100, grade: 'A'),
          SubjectResult(
              name: 'English', marksObtained: 85, totalMarks: 100, grade: 'B+'),
        ],
      },
    ];

    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        title: const Text('Exams & Results'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        bottom: TabBar(
          controller: _tabController,
          dividerColor: Colors.transparent,
          indicator: UnderlineTabIndicator(
            borderSide: BorderSide(color: theme.colorScheme.primary, width: 3),
            insets: const EdgeInsets.symmetric(horizontal: 32),
          ),
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor:
              theme.colorScheme.onSurface.withValues(alpha: 0.7),
          tabs: const [
            Tab(text: 'EXAMS'),
            Tab(text: 'RESULTS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          ListView.builder(
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: exams.length,
            itemBuilder: (context, index) {
              final exam = exams[index];
              return ExamCard(
                examName: exam['name'] as String,
                date: exam['date'] as String,
                time: exam['time'] as String,
                subject: exam['subject'] as String,
                venue: exam['venue'] as String?,
                status: exam['status'] as ExamStatus,
                onTap: () {},
              );
            },
          ),
          ListView.builder(
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: results.length,
            itemBuilder: (context, index) {
              final result = results[index];
              return ResultCard(
                examName: result['name'] as String,
                date: result['date'] as String,
                grade: result['grade'] as String,
                percentage: result['percentage'] as String,
                subjectResults: result['subjects'] as List<SubjectResult>,
                onTap: () {
                  _showResultDetails(context, result);
                },
              );
            },
          ),
        ],
      ),
    );
  }

  void _showResultDetails(BuildContext context, Map<String, dynamic> result) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          maxChildSize: 0.9,
          minChildSize: 0.5,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            result['name'] as String,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: _getGradeColor(result['grade'] as String)
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: _getGradeColor(result['grade'] as String),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            result['grade'] as String,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: _getGradeColor(result['grade'] as String),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          result['date'] as String,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        Text(
                          'Overall: ${result['percentage']}%',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Subject-wise Performance',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(3),
                        1: FlexColumnWidth(2),
                        2: FlexColumnWidth(1.5),
                      },
                      border: TableBorder.all(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Theme.of(context)
                                .colorScheme
                                .outline
                                .withValues(alpha: 0.3)
                            : Colors.grey.shade300,
                        width: 1,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      children: [
                        TableRow(
                          decoration: BoxDecoration(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Theme.of(context)
                                        .colorScheme
                                        .surface
                                        .withValues(alpha: 0.3)
                                    : Colors.grey.shade100,
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(8)),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                'Subject',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                'Marks',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                'Grade',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                        ...(result['subjects'] as List<SubjectResult>)
                            .map((subject) {
                          return TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Text(
                                  subject.name,
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Text(
                                  '${subject.marksObtained}/${subject.totalMarks}',
                                  style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: _getGradeColor(subject.grade)
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    subject.grade,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: _getGradeColor(subject.grade),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _downloadResultPdf(context, result),
                        icon: const Icon(Icons.download),
                        label: const Text('Download Result'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'A+':
      case 'A':
        return Colors.green.shade700;
      case 'B+':
      case 'B':
        return Colors.blue.shade700;
      case 'C+':
      case 'C':
        return Colors.orange.shade700;
      case 'D+':
      case 'D':
        return Colors.deepOrange;
      case 'F':
        return Colors.red.shade700;
      default:
        return Colors.grey.shade700;
    }
  }
}
