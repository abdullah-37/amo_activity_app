import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../widgets/water_drop_widget.dart';
import '../widgets/weekly_progress.dart';
import '../widgets/history_container.dart';
import '../widgets/floating_action_buttons.dart';

class WaterTrackerScreen extends StatefulWidget {
  final int initialIntake;
  final int goal;

  const WaterTrackerScreen({
    super.key,
    required this.initialIntake,
    required this.goal,
  });

  @override
  State<WaterTrackerScreen> createState() => _WaterTrackerScreenState();
}

class _WaterTrackerScreenState extends State<WaterTrackerScreen>
    with SingleTickerProviderStateMixin {
  late int waterIntake;
  Map<DateTime, List<Map<String, dynamic>>> allHistory = {};
  DateTime selectedDate = DateTime.now();
  bool isDrinking = false;
  bool isCalendarOpen = false;
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    waterIntake = widget.initialIntake;
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    _initializeSampleData();
  }

  void _initializeSampleData() {
    final today = DateTime.now();
    final dateKey = DateTime(today.year, today.month, today.day);

    allHistory[dateKey] = [
      {"time": "10:30 AM", "amount": 250},
      {"time": "2:15 PM", "amount": 300},
      {"time": "5:45 PM", "amount": 250},
    ];

    for (int i = 1; i <= 7; i++) {
      final pastDate = today.subtract(Duration(days: i));
      final pastDateKey = DateTime(pastDate.year, pastDate.month, pastDate.day);
      allHistory[pastDateKey] = [
        {"time": "9:00 AM", "amount": 200},
        {"time": "1:30 PM", "amount": 250},
        {"time": "6:00 PM", "amount": 200},
      ];
    }
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  void addWater(int amount) {
    setState(() {
      final dateKey = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);

      if (isSameDay(selectedDate, DateTime.now())) {
        waterIntake = (waterIntake + amount).clamp(0, widget.goal);
      }

      if (allHistory[dateKey] == null) allHistory[dateKey] = [];

      allHistory[dateKey]!.insert(0, {
        "time": TimeOfDay.now().format(context),
        "amount": amount,
      });
    });
  }

  void startDrinking() {
    setState(() {
      isDrinking = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      addWater(200);
      setState(() {
        isDrinking = false;
      });
    });
  }

  int _getTotalIntakeForDate(DateTime date) {
    final dateKey = DateTime(date.year, date.month, date.day);
    final dayHistory = allHistory[dateKey] ?? [];
    return dayHistory.fold<int>(0, (sum, record) => sum + (record["amount"] as int));
  }

  double _getProgressForDate(DateTime date) {
    final intake = _getTotalIntakeForDate(date);
    return (intake / widget.goal).clamp(0.0, 1.0);
  }

  void _onDateSelected(DateTime selected) {
    setState(() {
      selectedDate = selected;
      if (isSameDay(selected, DateTime.now())) {
        waterIntake = _getTotalIntakeForDate(selected);
      }
      isCalendarOpen = false;
    });
  }

  void _toggleCalendar() {
    setState(() {
      isCalendarOpen = !isCalendarOpen;
    });
  }

  // Calendar day builder: only progress green, date circle is plain white
  Widget _buildCalendarDay(DateTime date) {
    final progress = _getProgressForDate(date);

    return Container(
      margin: const EdgeInsets.all(4),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Green progress ring
          SizedBox(
            width: 35,
            height: 35,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 3,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
            ),
          ),
          // White circle with black text
          Container(
            width: 25,
            height: 25,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Center(
              child: Text(
                '${date.day}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentIntake = isSameDay(selectedDate, DateTime.now())
        ? waterIntake
        : _getTotalIntakeForDate(selectedDate);

    double percent = currentIntake / widget.goal;
    if (percent.isNaN || percent.isInfinite) percent = 0.0;
    percent = percent.clamp(0.0, 1.0);

    final currentHistory =
        allHistory[DateTime(selectedDate.year, selectedDate.month, selectedDate.day)] ?? [];

    final double drawerHeight = 400;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Water Tracker',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            fontFamily: 'Josefin Sans',
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              isCalendarOpen ? Icons.settings : Icons.calendar_month_outlined,
              color: Colors.black,
            ),
            onPressed: _toggleCalendar,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main content
          Positioned.fill(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  WeeklyProgress(
                    selectedDate: selectedDate,
                    getProgressForDate: _getProgressForDate,
                    onDateSelected: _onDateSelected,
                  ),
                  const SizedBox(height: 20),
                  WaterDropWidget(
                    currentIntake: currentIntake,
                    goal: widget.goal,
                    percent: percent,
                    waveController: _waveController,
                  ),
                  const SizedBox(height: 20),
                  HistoryContainer(
                    history: currentHistory,
                    selectedDate: selectedDate,
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          // Blur + semi-transparent overlay
          if (isCalendarOpen)
            Positioned.fill(
              child: GestureDetector(
                onTap: _toggleCalendar,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    color: Colors.black.withOpacity(0.3),
                  ),
                ),
              ),
            ),

          // Calendar drawer
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            top: isCalendarOpen ? kToolbarHeight : -drawerHeight,
            left: 16,
            right: 16,
            height: drawerHeight,
            child: GestureDetector(
              onTap: () {}, // Prevent closing when tapping on calendar
              child: Material(
                borderRadius: BorderRadius.circular(20),
                elevation: 8,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white.withOpacity(0.95),
                  ),
                  child: TableCalendar<Map<String, dynamic>>(
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2030, 12, 31),
                    focusedDay: selectedDate,
                    selectedDayPredicate: (day) => isSameDay(selectedDate, day),
                    onDaySelected: (selectedDay, focusedDay) =>
                        _onDateSelected(selectedDay),
                    calendarStyle: const CalendarStyle(
                      outsideDaysVisible: false,
                      selectedDecoration:
                      BoxDecoration(color: Colors.transparent, shape: BoxShape.circle),
                      todayDecoration:
                      BoxDecoration(color: Colors.transparent, shape: BoxShape.circle),
                      defaultDecoration:
                      BoxDecoration(color: Colors.transparent, shape: BoxShape.circle),
                      markerDecoration: BoxDecoration(color: Colors.transparent),
                    ),
                    headerStyle: const HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                      leftChevronIcon: Icon(Icons.chevron_left, color: Colors.black),
                      rightChevronIcon: Icon(Icons.chevron_right, color: Colors.black),
                      titleTextStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Josefin Sans',
                      ),
                    ),
                    calendarBuilders: CalendarBuilders(
                      defaultBuilder: (context, date, _) => _buildCalendarDay(date),
                      selectedBuilder: (context, date, _) => _buildCalendarDay(date),
                      todayBuilder: (context, date, _) => _buildCalendarDay(date),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: !isCalendarOpen
          ? FloatingActionButtons(
        onAddWater: addWater,
        onStartDrinking: startDrinking,
        isDrinking: isDrinking,
        waterIntake: currentIntake,
        goal: widget.goal,
        canAddWater: isSameDay(selectedDate, DateTime.now()),
      )
          : null,
    );
  }
}
