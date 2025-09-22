import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

// A private helper widget to apply the shimmer effect consistently.
Widget _shimmerWrapper(BuildContext context, Widget child) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final base = isDark ? const Color(0xFF2A2E35) : Colors.grey.shade300;
  final highlight = isDark ? const Color(0xFF3A3F47) : Colors.grey.shade100;
  return Shimmer.fromColors(
    baseColor: base,
    highlightColor: highlight,
    period: const Duration(milliseconds: 1200),
    child: child,
  );
}

// --- SKELETONS ---

/// A skeleton loader that mimics the layout of the Homework screen.
class HomeworkSkeleton extends StatelessWidget {
  const HomeworkSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseColor = theme.brightness == Brightness.dark
        ? const Color(0xFF2A2E35)
        : Colors.grey.shade300;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: _shimmerWrapper(
          context,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header placeholder
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Container(height: 20, width: 200, color: baseColor),
              ),
              // List of homework cards placeholder
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: 5,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (_, __) => Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: baseColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A skeleton loader that mimics the layout of the Timetable screen.
class TimeTableSkeleton extends StatelessWidget {
  const TimeTableSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseColor = theme.brightness == Brightness.dark
        ? const Color(0xFF2A2E35)
        : Colors.grey.shade300;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: _shimmerWrapper(
          context,
          ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: 6,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, __) => Container(
              height: 80,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: baseColor,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A skeleton loader that mimics the layout of the Support screen.
class SupportSkeleton extends StatelessWidget {
  const SupportSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseColor = theme.brightness == Brightness.dark
        ? const Color(0xFF2A2E35)
        : Colors.grey.shade300;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: _shimmerWrapper(
          context,
          ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: 7,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, __) => Container(
              height: 80,
              decoration: BoxDecoration(
                color: baseColor,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A skeleton loader that mimics the layout of the Calendar screen.
class CalendarSkeleton extends StatelessWidget {
  const CalendarSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseColor = theme.brightness == Brightness.dark
        ? const Color(0xFF2A2E35)
        : Colors.grey.shade300;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: _shimmerWrapper(
          context,
          ListView(
            physics:
                const NeverScrollableScrollPhysics(), // Prevents scrolling on the skeleton
            padding: const EdgeInsets.all(16.0),
            children: [
              // Calendar placeholder
              Container(
                height: 380,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              const SizedBox(height: 24),
              // "Upcoming Events" title placeholder
              Padding(
                padding: const EdgeInsets.only(left: 4.0),
                child: Container(
                  height: 24,
                  width: 200,
                  color: baseColor,
                  margin: const EdgeInsets.only(bottom: 16.0),
                ),
              ),
              // Event card placeholders
              Container(
                height: 80,
                margin: const EdgeInsets.only(bottom: 12.0),
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              Container(
                height: 80,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A skeleton loader that mimics the layout of the Attendance screen.
class AttendanceSkeleton extends StatelessWidget {
  const AttendanceSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseColor = theme.brightness == Brightness.dark
        ? const Color(0xFF2A2E35)
        : Colors.grey.shade300;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: _shimmerWrapper(
          context,
          ListView(
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16.0),
            children: [
              // Calendar placeholder
              Container(
                height: 380,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              const SizedBox(height: 24),
              // "Attendance Summary" title placeholder
              Padding(
                padding: const EdgeInsets.only(left: 4.0),
                child: Container(
                  height: 24,
                  width: 200,
                  color: baseColor,
                  margin: const EdgeInsets.only(bottom: 16.0),
                ),
              ),
              // Attendance summary placeholders
              Container(
                height: 80,
                margin: const EdgeInsets.only(bottom: 12.0),
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              Container(
                height: 80,
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A skeleton loader that mimics the layout of the Notice Board screen.
class NoticeBoardSkeleton extends StatelessWidget {
  const NoticeBoardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseColor = theme.brightness == Brightness.dark
        ? const Color(0xFF2A2E35)
        : Colors.grey.shade300;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: _shimmerWrapper(
          context,
          ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: 4,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (_, __) => Container(
              height: 160,
              decoration: BoxDecoration(
                color: baseColor,
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FeesSkeleton extends StatelessWidget {
  const FeesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final base = isDark ? const Color(0xFF2A2E35) : Colors.grey.shade300;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: _shimmerWrapper(
          context,
          ListView.separated(
            padding: const EdgeInsets.all(16),
            itemBuilder: (_, __) => Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: base,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 16, width: 180, color: base),
                  const SizedBox(height: 10),
                  Container(height: 12, width: 120, color: base),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Container(height: 14, width: 80, color: base),
                      const Spacer(),
                      Container(
                          height: 32,
                          width: 90,
                          decoration: BoxDecoration(
                              color: base,
                              borderRadius: BorderRadius.circular(8))),
                    ],
                  ),
                ],
              ),
            ),
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemCount: 6,
          ),
        ),
      ),
    );
  }
}

class AcademicsSkeleton extends StatelessWidget {
  const AcademicsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: _shimmerWrapper(
          context,
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Tab placeholders
                Row(
                  children: [
                    Expanded(
                        child: Container(
                            height: 36,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18)))),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Container(
                            height: 36,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18)))),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.separated(
                    itemBuilder: (_, __) => Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                              height: 16,
                              width: double.infinity,
                              color: Colors.white),
                          const SizedBox(height: 8),
                          FractionallySizedBox(
                              widthFactor: 0.5,
                              child:
                                  Container(height: 12, color: Colors.white)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Container(
                                  height: 12, width: 80, color: Colors.white),
                              const SizedBox(width: 12),
                              Container(
                                  height: 12, width: 80, color: Colors.white),
                            ],
                          ),
                        ],
                      ),
                    ),
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemCount: 5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
