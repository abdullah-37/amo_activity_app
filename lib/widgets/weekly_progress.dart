import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class WeeklyProgress extends StatelessWidget {
  final DateTime selectedDate;
  final double Function(DateTime) getProgressForDate;
  final Function(DateTime) onDateSelected;

  const WeeklyProgress({
    super.key,
    required this.selectedDate,
    required this.getProgressForDate,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    final startOfWeek = selectedDate.subtract(Duration(days: selectedDate.weekday - 1));
    final weekDates = List.generate(7, (i) => startOfWeek.add(Duration(days: i)));

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(7, (i) {
          final date = weekDates[i];
          final isSelected = isSameDay(date, selectedDate);
          final isToday = isSameDay(date, DateTime.now());
          final progress = getProgressForDate(date);

          return GestureDetector(
            onTap: () => onDateSelected(date),
            child: Column(
              children: [
                Text(
                  days[i],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.green[600] : Colors.black87,
                    fontFamily: 'Josefin Sans',
                  ),
                ),
                const SizedBox(height: 8),

                // Day container with progress
                Container(
                  padding: isSelected ? const EdgeInsets.all(4) : EdgeInsets.zero,
                  decoration: isSelected
                      ? BoxDecoration(
                    color: Colors.green[100],
                    borderRadius: BorderRadius.circular(20),
                  )
                      : null,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 35,
                        height: 35,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? Colors.white
                              : isToday
                              ? Colors.grey[200]
                              : Colors.grey[200],
                        ),
                      ),
                      SizedBox(
                        width: 35,
                        height: 35,
                        child: CircularProgressIndicator(
                          value: progress.clamp(0.0, 1.0),
                          strokeWidth: 3.5,
                          backgroundColor: Colors.transparent,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isSelected
                                ? Colors.green[600]!
                                : isToday
                                ? Colors.green[400]!
                                : Colors.green[400]!,
                          ),
                        ),
                      ),
                      Text(
                        "${date.day}",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? Colors.green[600]
                              : isToday
                              ? Colors.black
                              : Colors.black87,
                          fontFamily: 'Josefin Sans',
                        ),
                      ),
                    ],
                  ),
                ),

                // Drop indicator below selected day
                const SizedBox(height: 6),
                if (isSelected)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.green[600],
                      borderRadius: const BorderRadius.all(Radius.circular(5)),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}