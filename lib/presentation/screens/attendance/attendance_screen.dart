import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // Mock data for attendance
  final Map<DateTime, bool> _attendanceData = {
    DateTime.utc(2025, 8, 1): true,
    DateTime.utc(2025, 8, 2): true,
    DateTime.utc(2025, 8, 4): true,
    DateTime.utc(2025, 8, 5): false, // Absent
    DateTime.utc(2025, 8, 6): true,
    DateTime.utc(2025, 8, 7): true,
    DateTime.utc(2025, 8, 8): true,
    DateTime.utc(2025, 8, 11): true,
    DateTime.utc(2025, 8, 12): true,
    DateTime.utc(2025, 8, 13): true,
    DateTime.utc(2025, 8, 14): true,
    DateTime.utc(2025, 8, 15): true, // Holiday (Independence Day)
    DateTime.utc(2025, 8, 18): true,
    DateTime.utc(2025, 8, 19): true,
    DateTime.utc(2025, 8, 20): false, // Absent
  };

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _focusedDay =
        DateTime.utc(2025, 8, 21); // Set initial focus for demonstration
  }

  void _showMonthYearPicker() {
    int selectedMonth = _focusedDay.month;
    int selectedYear = _focusedDay.year;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      builder: (BuildContext context) {
        return ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24.0)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .surface
                    .withValues(alpha: 0.85),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Select Date',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        TextButton(
                          child: const Text('Done',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          onPressed: () {
                            setState(() {
                              _focusedDay = DateTime(
                                  selectedYear, selectedMonth, _focusedDay.day);
                            });
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: CupertinoPicker(
                            magnification: 1.22,
                            squeeze: 1.2,
                            useMagnifier: true,
                            itemExtent: 32.0,
                            selectionOverlay:
                                const CupertinoPickerDefaultSelectionOverlay(
                              background: Colors.transparent,
                            ),
                            scrollController: FixedExtentScrollController(
                                initialItem: selectedMonth - 1),
                            onSelectedItemChanged: (int index) {
                              selectedMonth = index + 1;
                            },
                            children: List<Widget>.generate(12, (int index) {
                              return Center(
                                  child: Text(DateFormat.MMMM()
                                      .format(DateTime(0, index + 1))));
                            }),
                          ),
                        ),
                        Expanded(
                          child: CupertinoPicker(
                            magnification: 1.22,
                            squeeze: 1.2,
                            useMagnifier: true,
                            itemExtent: 32.0,
                            selectionOverlay:
                                const CupertinoPickerDefaultSelectionOverlay(
                              background: Colors.transparent,
                            ),
                            scrollController: FixedExtentScrollController(
                                initialItem:
                                    selectedYear - (DateTime.now().year - 5)),
                            onSelectedItemChanged: (int index) {
                              selectedYear = DateTime.now().year - 5 + index;
                            },
                            children: List<Widget>.generate(11, (int index) {
                              return Center(
                                  child: Text((DateTime.now().year - 5 + index)
                                      .toString()));
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final presentDays =
        _attendanceData.values.where((present) => present).length;
    final absentDays =
        _attendanceData.values.where((present) => !present).length;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Attendance'),
        centerTitle: true,
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: SingleChildScrollView(
        // --- THIS IS THE FIX ---
        // ClampingScrollPhysics prevents scrolling if the content fits on the screen.
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'All time: 180/200',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '90%',
                      style: TextStyle(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 20,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                Container(
                  height: 20,
                  margin: const EdgeInsets.only(bottom: 5, left: 10, right: 10),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ]),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: TableCalendar(
                    availableGestures: AvailableGestures.horizontalSwipe,
                    rowHeight: 48,
                    firstDay: DateTime.utc(2010, 1, 1),
                    lastDay: DateTime.utc(2040, 12, 31),
                    focusedDay: _focusedDay,
                    selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        _selectedDay = selectedDay;
                        _focusedDay = focusedDay;
                      });
                    },
                    onPageChanged: (focusedDay) {
                      setState(() {
                        _focusedDay = focusedDay;
                      });
                    },
                    headerStyle: const HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                      titleTextStyle:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      headerPadding: EdgeInsets.only(bottom: 12.0),
                      leftChevronIcon:
                          Icon(Icons.chevron_left, color: Colors.blue),
                      rightChevronIcon:
                          Icon(Icons.chevron_right, color: Colors.blue),
                    ),
                    calendarStyle: CalendarStyle(
                      outsideDaysVisible: false,
                      todayDecoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    calendarBuilders: CalendarBuilders(
                      headerTitleBuilder: (context, date) {
                        return GestureDetector(
                          onTap: _showMonthYearPicker,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Text(
                                DateFormat.y().format(date),
                                style: TextStyle(
                                  fontSize: 72,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.withValues(alpha: 0.2),
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    DateFormat.MMMM().format(date),
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Icon(Icons.arrow_drop_down,
                                      color: Colors.blue),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                      defaultBuilder: (context, day, focusedDay) {
                        final attendanceStatus = _attendanceData[
                            DateTime.utc(day.year, day.month, day.day)];
                        return Container(
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: attendanceStatus != null
                              ? BoxDecoration(
                                  color: attendanceStatus
                                      ? Colors.green
                                      : Colors.red,
                                  shape: BoxShape.circle,
                                )
                              : null,
                          child: Text(
                            '${day.day}',
                            style: TextStyle(
                              color: attendanceStatus != null
                                  ? Colors.white
                                  : null,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Present: $presentDays days',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      'Absent: $absentDays day',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
