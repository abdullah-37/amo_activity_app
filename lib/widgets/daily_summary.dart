// widgets/daily_summary.dart
import 'package:amo/screens/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../screens/fasting_chart_screen.dart';

class DailySummary extends StatelessWidget {
  const DailySummary({super.key});

  @override
  Widget build(BuildContext context) {
    double weight = 89.5;
    double start = 100;
    double goal = 76;
    double percent = (start - weight) / (start - goal);

    // Prevent invalid percent (negative or > 1)
    percent = percent.clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            children: [
              Text(
                "Daily Summary",
                style: GoogleFonts.josefinSans(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FastingChartScreen(),
                    ),
                  );
                },
                child: Icon(
                  Icons.arrow_forward,
                  color: AppColors.green,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(color: Colors.grey.shade300, thickness: 1),
          const SizedBox(height: 10),

          /// Current Weight Row
          Row(
            children: [
              Text(
                "$weight ",
                style: GoogleFonts.josefinSans(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "kg",
                style: GoogleFonts.josefinSans(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                height: 18,
                width: 18,
                decoration: BoxDecoration(
                  color: AppColors.green,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              Text(
                " -2.5 kg",
                style: GoogleFonts.josefinSans(
                  fontSize: 14,
                  color: AppColors.green,
                ),
              ),
              const Spacer(),
              const Icon(Icons.edit_outlined, size: 20),
            ],
          ),
          const SizedBox(height: 10),

          /// Progress Bar
          Center(
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.9,
              child: LinearPercentIndicator(
                lineHeight: 15.0,
                animation: true,
                animationDuration: 2000,
                percent: percent,
                progressColor: AppColors.green,
                backgroundColor: Colors.grey.shade300,
                barRadius: const Radius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 8),

          /// Start & Goal
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Starting: ${start.toStringAsFixed(1)} kg",
                style: GoogleFonts.josefinSans(color: Colors.grey),
              ),
              Text(
                "Goal: ${goal.toStringAsFixed(1)} kg",
                style: GoogleFonts.josefinSans(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
