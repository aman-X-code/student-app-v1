import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'dart:collection';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:icalendar_parser/icalendar_parser.dart';

class Event {
  final String title;
  final String time;
  final Color color;

  Event({required this.title, required this.time, required this.color});

  @override
  String toString() => title;
}

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late final ValueNotifier<List<Event>> _selectedEvents;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  LinkedHashMap<DateTime, List<Event>> _events = LinkedHashMap();

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));

    _loadAllEvents();
  }

  Future<void> _loadAllEvents() async {
    final schoolEvents = _getMockSchoolEvents();
    final holidayEvents = await _fetchAndParseHolidays();

    final allEvents = {...schoolEvents};
    holidayEvents.forEach((date, eventList) {
      if (allEvents.containsKey(date)) {
        allEvents[date]!.addAll(eventList);
      } else {
        allEvents[date] = eventList;
      }
    });

    if (mounted) {
      setState(() {
        _events = LinkedHashMap<DateTime, List<Event>>(
          equals: isSameDay,
          hashCode: (key) => key.day * 1000000 + key.month * 10000 + key.year,
        )..addAll(allEvents);

        _selectedEvents.value = _getEventsForDay(_selectedDay!);
      });
    }
  }

  Future<Map<DateTime, List<Event>>> _fetchAndParseHolidays() async {
    final holidayEvents = <DateTime, List<Event>>{};
    try {
      final url = Uri.parse(
          'https://calendar.google.com/calendar/ical/en.indian%23holiday%40group.v.calendar.google.com/public/basic.ics');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final iCalendar = ICalendar.fromString(response.body);
        for (final eventData in iCalendar.data) {
          final dtStart = eventData['dtstart']?.toDateTime();
          final summary = eventData['summary'];
          if (dtStart != null && summary != null) {
            final date = DateTime.utc(dtStart.year, dtStart.month, dtStart.day);
            final event = Event(
              title: summary,
              time: 'All Day',
              color: Colors.green.shade400,
            );
            if (holidayEvents.containsKey(date)) {
              holidayEvents[date]!.add(event);
            } else {
              holidayEvents[date] = [event];
            }
          }
        }
      }
    } catch (e) {
      // Error fetching holidays - handled silently for production
    }
    return holidayEvents;
  }

  Map<DateTime, List<Event>> _getMockSchoolEvents() {
    final now = DateTime.now();
    return {
      DateTime.utc(now.year, now.month, now.day): [
        Event(
            title: 'Parent-Teacher Meeting',
            time: '4pm - 6pm',
            color: Colors.red),
      ],
      DateTime.utc(now.year, now.month, now.day + 1): [
        Event(
            title: 'Poetry Competition',
            time: '11am - 1pm',
            color: Colors.teal),
      ],
      DateTime.utc(now.year, now.month, 5): [
        Event(title: 'Diwali Break', time: 'All Day', color: Colors.orange),
      ],
      DateTime.utc(now.year, now.month, 12): [
        Event(
            title: 'Annual Sports Day', time: '9am - 3pm', color: Colors.blue),
      ],
      DateTime.utc(now.year, now.month, 19): [
        Event(
            title: 'Guru Nanak Jayanti', time: 'All Day', color: Colors.orange),
      ],
      DateTime.utc(now.year, now.month, 26): [
        Event(
            title: 'Science Exhibition',
            time: '10am - 1pm',
            color: Colors.purple),
      ],
      DateTime.utc(now.year, now.month, 15): [
        Event(title: 'Event A', time: '10am', color: Colors.red),
        Event(title: 'Event B', time: '2pm', color: Colors.blue),
        Event(title: 'Event C', time: '6pm', color: Colors.green),
      ],
    };
  }

  @override
  void dispose() {
    _selectedEvents.dispose();
    super.dispose();
  }

  List<Event> _getEventsForDay(DateTime day) {
    return _events[DateTime.utc(day.year, day.month, day.day)] ?? [];
  }

  List<Event> _getEventsForDayWithSingleMarker(DateTime day) {
    if (_events.containsKey(DateTime.utc(day.year, day.month, day.day))) {
      return [_events[DateTime.utc(day.year, day.month, day.day)]!.first];
    }
    return [];
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
        _selectedEvents.value = _getEventsForDay(selectedDay);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Calendar'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16.0),
        children: [
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
            ),
            child: TableCalendar<Event>(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: _onDaySelected,
              availableGestures: AvailableGestures.horizontalSwipe,
              calendarFormat: CalendarFormat.month,
              onPageChanged: (focusedDay) {
                setState(() {
                  _focusedDay = focusedDay;
                });
              },
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: theme.textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary),
                leftChevronIcon:
                    Icon(Icons.chevron_left, color: theme.colorScheme.primary),
                rightChevronIcon:
                    Icon(Icons.chevron_right, color: theme.colorScheme.primary),
              ),
              daysOfWeekStyle: const DaysOfWeekStyle(
                weekdayStyle: TextStyle(fontWeight: FontWeight.bold),
                weekendStyle: TextStyle(fontWeight: FontWeight.bold),
              ),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                markerDecoration: BoxDecoration(
                  color: theme.colorScheme.secondary,
                  shape: BoxShape.circle,
                ),
              ),
              calendarBuilders: CalendarBuilders(
                defaultBuilder: (context, day, focusedDay) {
                  final events = _getEventsForDayWithSingleMarker(day);
                  final hasEvents = events.isNotEmpty;

                  return Container(
                    margin: const EdgeInsets.all(1),
                    child: Stack(
                      children: [
                        // Date number
                        Center(
                          child: Text(
                            '${day.day}',
                            style: TextStyle(
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                        // Event marker at the top
                        if (hasEvents)
                          Positioned(
                            top: 2,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.secondary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 24.0, left: 4.0, bottom: 16.0),
            child: Text(
              'Events',
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          ValueListenableBuilder<List<Event>>(
            valueListenable: _selectedEvents,
            builder: (context, value, _) {
              if (value.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.0),
                  child: Center(child: Text('No events for this day.')),
                );
              }
              return Column(
                children: value
                    .map((event) => Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                  color: Colors.grey.withValues(alpha: 0.2))),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: event.color.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      DateFormat.d().format(_selectedDay!),
                                      style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: event.color),
                                    ),
                                    Text(
                                      DateFormat.MMM()
                                          .format(_selectedDay!)
                                          .toUpperCase(),
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                          color: event.color),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      event.title,
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(event.time,
                                        style: theme.textTheme.bodyMedium),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ))
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
