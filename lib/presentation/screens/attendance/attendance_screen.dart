import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

// Data model for events
class Event {
  final DateTime date;
  final String title;
  final String type; // 'Event' or 'Holiday'

  Event({required this.date, required this.title, required this.type});
}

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
    DateTime.utc(2021, 11, 1): true,
    DateTime.utc(2021, 11, 2): true,
    DateTime.utc(2021, 11, 3): true,
    DateTime.utc(2021, 11, 4): true,
    DateTime.utc(2021, 11, 5): true, // Friday
    DateTime.utc(2021, 11, 6): true,
    DateTime.utc(2021, 11, 7): true,
    DateTime.utc(2021, 11, 8): true,
    DateTime.utc(2021, 11, 9): true,
    DateTime.utc(2021, 11, 10): true,
    DateTime.utc(2021, 11, 11): true,
    DateTime.utc(2021, 11, 12): true, // Friday
    DateTime.utc(2021, 11, 13): true,
    DateTime.utc(2021, 11, 14): true,
    DateTime.utc(2021, 11, 15): true,
    DateTime.utc(2021, 11, 16): true,
    DateTime.utc(2021, 11, 17): true,
    DateTime.utc(2021, 11, 18): false, // Absent
    DateTime.utc(2021, 11, 19): true, // Friday
    DateTime.utc(2021, 11, 23): true,
    DateTime.utc(2021, 11, 24): true,
    DateTime.utc(2021, 11, 25): true,
    DateTime.utc(2021, 11, 26): true, // Friday
    DateTime.utc(2021, 11, 27): true,
    DateTime.utc(2021, 11, 28): true,
  };

  // Mock data for events and holidays
  final List<Event> _events = [
    Event(date: DateTime.utc(2021, 11, 5), title: 'Diwali Break', type: 'Holiday'),
    Event(date: DateTime.utc(2021, 11, 12), title: 'Annual Sports Day', type: 'Event'),
    Event(date: DateTime.utc(2021, 11, 19), title: 'Guru Nanak Jayanti', type: 'Holiday'),
    Event(date: DateTime.utc(2021, 11, 26), title: 'Science Exhibition', type: 'Event'),
  ];


  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    // Set the initial focused day to the mock data month for demonstration
    _focusedDay = DateTime.utc(2021, 11, 15);
  }

  void _showMonthYearPicker() {
    int selectedMonth = _focusedDay.month;
    int selectedYear = _focusedDay.year;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent, // Make sheet transparent for blur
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
                color: Theme.of(context).colorScheme.surface.withOpacity(0.85),
              ),
              child: Column(
                children: [
                  // Header for the picker
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Select Date',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        TextButton(
                          child: const Text('Done', style: TextStyle(fontWeight: FontWeight.bold)),
                          onPressed: () {
                            setState(() {
                              _focusedDay = DateTime(selectedYear, selectedMonth, _focusedDay.day);
                            });
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ),
                  // The Divider is now removed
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
                            selectionOverlay: const CupertinoPickerDefaultSelectionOverlay(
                              background: Colors.transparent,
                            ),
                            scrollController: FixedExtentScrollController(initialItem: selectedMonth - 1),
                            onSelectedItemChanged: (int index) {
                              selectedMonth = index + 1;
                            },
                            children: List<Widget>.generate(12, (int index) {
                              return Center(child: Text(DateFormat.MMMM().format(DateTime(0, index + 1))));
                            }),
                          ),
                        ),
                        Expanded(
                          child: CupertinoPicker(
                            magnification: 1.22,
                            squeeze: 1.2,
                            useMagnifier: true,
                            itemExtent: 32.0,
                            selectionOverlay: const CupertinoPickerDefaultSelectionOverlay(
                              background: Colors.transparent,
                            ),
                            scrollController: FixedExtentScrollController(initialItem: selectedYear - (DateTime.now().year - 5)),
                            onSelectedItemChanged: (int index) {
                              selectedYear = DateTime.now().year - 5 + index;
                            },
                            children: List<Widget>.generate(11, (int index) {
                              return Center(child: Text((DateTime.now().year - 5 + index).toString()));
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
    final presentDays = _attendanceData.values.where((present) => present).length;
    final absentDays = _attendanceData.values.where((present) => !present).length;

    // Filter events for the currently focused month
    final eventsForMonth = _events.where((event) {
      return event.date.year == _focusedDay.year && event.date.month == _focusedDay.month;
    }).toList();


    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'), // Changed title
        centerTitle: true,
        backgroundColor: theme.colorScheme.background,
        elevation: 0,
        foregroundColor: theme.colorScheme.onBackground,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall Summary Card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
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
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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

            // Calendar with 3D effect
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                // Bottom layer for 3D effect
                Container(
                  height: 20,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                // Middle layer for 3D effect
                Container(
                  height: 20,
                  margin: const EdgeInsets.only(bottom: 5, left: 10, right: 10),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                // Top layer (the actual calendar)
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ]
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: TableCalendar(
                    availableGestures: AvailableGestures.horizontalSwipe, // This is the fix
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
                    headerStyle: HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                      titleTextStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      headerPadding: const EdgeInsets.only(bottom: 12.0),
                      leftChevronIcon: const Icon(Icons.chevron_left, color: Colors.blue),
                      rightChevronIcon: const Icon(Icons.chevron_right, color: Colors.blue),
                    ),
                    calendarStyle: CalendarStyle(
                      outsideDaysVisible: false,
                      todayDecoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.2),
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
                                  color: Colors.grey.withOpacity(0.2), // Darker year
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
                                  const Icon(Icons.arrow_drop_down, color: Colors.blue),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                      // This builder now handles only the attendance status
                      defaultBuilder: (context, day, focusedDay) {
                        final attendanceStatus = _attendanceData[DateTime.utc(day.year, day.month, day.day)];

                        return Container(
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: attendanceStatus != null
                              ? BoxDecoration(
                            color: attendanceStatus ? Colors.green : Colors.red,
                            shape: BoxShape.circle,
                          )
                              : null,
                          child: Text(
                            '${day.day}',
                            style: TextStyle(
                              color: attendanceStatus != null ? Colors.white : null,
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

            // Legend
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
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
                      color: Colors.red.withOpacity(0.1),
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
            const SizedBox(height: 32),

            // Events and Holidays Section
            Center( // Centered the heading
              child: Text(
                'Events & Holidays',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),

            if (eventsForMonth.isEmpty)
              const Center(child: Text('No events or holidays for this month.'))
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: eventsForMonth.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final event = eventsForMonth[index];
                  final isHoliday = event.type == 'Holiday';
                  final color = isHoliday ? Colors.orange : theme.colorScheme.primary;

                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        // Date Indicator
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Text(
                                DateFormat.d().format(event.date),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              Text(
                                DateFormat.MMM().format(event.date).toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Event Details
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              event.type,
                              style: TextStyle(
                                color: theme.colorScheme.onSurface.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
