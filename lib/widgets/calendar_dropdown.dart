import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:google_fonts/google_fonts.dart';

class CalendarDropdown extends StatelessWidget {
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;
  final double Function(DateTime) getProgressForDate;

  const CalendarDropdown({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    required this.getProgressForDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: TableCalendar<dynamic>(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: selectedDate,
        selectedDayPredicate: (day) => isSameDay(selectedDate, day),
        onDaySelected: (selectedDay, focusedDay) {
          onDateSelected(selectedDay);
        },
        calendarFormat: CalendarFormat.month,
        startingDayOfWeek: StartingDayOfWeek.monday,
        headerVisible: false,
        daysOfWeekVisible: true,
        calendarStyle: CalendarStyle(
          outsideDaysVisible: false,
          weekendTextStyle: GoogleFonts.josefinSans(color: Colors.black87),
          holidayTextStyle: GoogleFonts.josefinSans(color: Colors.black87),
          defaultTextStyle: GoogleFonts.josefinSans(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          selectedTextStyle: GoogleFonts.josefinSans(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          todayTextStyle: GoogleFonts.josefinSans(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          selectedDecoration: const BoxDecoration(
            color: Colors.green,
            shape: BoxShape.circle,
          ),
          todayDecoration: const BoxDecoration(

            shape: BoxShape.circle,
          ),
          markerDecoration: const BoxDecoration(
            color: Colors.transparent,
          ),
        ),
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: GoogleFonts.josefinSans(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
          weekendStyle: GoogleFonts.josefinSans(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        calendarBuilders: CalendarBuilders(
          defaultBuilder: (context, day, focusedDay) {
            return _buildCalendarDay(day, false, false);
          },
          selectedBuilder: (context, day, focusedDay) {
            return _buildCalendarDay(day, true, false);
          },
          todayBuilder: (context, day, focusedDay) {
            return _buildCalendarDay(day, false, true);
          },
        ),
      ),
    );
  }

  Widget _buildCalendarDay(DateTime day, bool isSelected, bool isToday) {
    final progress = getProgressForDate(day);
    final hasData = progress > 0;

    return Container(
      margin: const EdgeInsets.all(4),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? Colors.green[600]
                  : isToday
                  ? Colors.white
                  : hasData
                  ? Colors.grey[100]
                  : Colors.transparent,
            ),
          ),

          // Progress indicator
          if (hasData && !isSelected && !isToday)
            SizedBox(
              width: 35,
              height: 35,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 3.5,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.green[400]!),
              ),
            ),

          // Day number
          Text(
            '${day.day}',
            style: GoogleFonts.josefinSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected || isToday
                  ? Colors.white
                  : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}