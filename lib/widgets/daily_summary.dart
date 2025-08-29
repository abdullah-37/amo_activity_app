import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../utils/app_colors.dart';

class DailySummary extends StatelessWidget {
  const DailySummary({super.key});

  @override
  Widget build(BuildContext context) {
    double weight = 89.5;
    double start = 100;
    double goal = 76;
    double percent = (start - weight) / (start - goal);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
              Icon(
                Icons.arrow_forward,
                color: AppColors.green,
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(
            color: Colors.grey.shade300,
            thickness: 1,
          ),
          const SizedBox(height: 10),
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
          const SizedBox(height: 10),Center(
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Starting: 100.0 kg",
                style: GoogleFonts.josefinSans(color: Colors.grey),
              ),
              Text(
                "Goal: 76 kg",
                style: GoogleFonts.josefinSans(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
