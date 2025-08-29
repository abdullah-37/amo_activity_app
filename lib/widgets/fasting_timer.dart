import 'dart:async';

import 'package:amo/screens/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FastingTimer extends StatefulWidget {
  const FastingTimer({super.key});

  @override
  State<FastingTimer> createState() => _FastingTimerState();
}

class _FastingTimerState extends State<FastingTimer> {
  Duration elapsed = const Duration(hours: 6, minutes: 25, seconds: 38);
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        elapsed += const Duration(seconds: 1);
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double percent = (elapsed.inHours % 16) / 16; // Example: 16h fast

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 220,
            width: 220,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Arc Painter
                CustomPaint(
                  size: const Size(220, 220),
                  painter: ArcProgressPainter(percent),
                ),

                // Center texts inside arc
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Time Since Last Fast",
                      style: GoogleFonts.josefinSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "${elapsed.inHours.toString().padLeft(2, '0')}:"
                      "${(elapsed.inMinutes % 60).toString().padLeft(2, '0')}:"
                      "${(elapsed.inSeconds % 60).toString().padLeft(2, '0')}",
                      style: GoogleFonts.josefinSans(
                        fontWeight: FontWeight.bold,
                        fontSize: 35,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Your next fast begins on",
                      style: GoogleFonts.josefinSans(
                        fontSize: 13,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Today 06:00 AM",
                      style: GoogleFonts.josefinSans(
                        fontSize: 13,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),

                // Small container under arc
                Positioned(
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.black),
                    ),
                    child: Row(
                      children: [
                        Text(
                          "14-10",
                          style: GoogleFonts.josefinSans(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.edit,
                          size: 16,
                          color: AppColors.green,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Buttons row
          Row(
            children: [
              const SizedBox(width: 30),
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.black),
                ),
                child: const Icon(
                  Icons.emoji_emotions_outlined,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Start Fasting",
                  style: GoogleFonts.josefinSans(color: Colors.white),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.black),
                ),
                child: const Icon(Icons.share_outlined, color: Colors.black),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Start and End fast times
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(
                    "Today, 06:00",
                    style: GoogleFonts.josefinSans(fontSize: 17),
                  ),
                  Text(
                    "Start Fast",
                    style: GoogleFonts.josefinSans(color: Colors.grey),
                  ),
                ],
              ),
              // Vertical Divider
              SizedBox(
                height: 40,
                child: const VerticalDivider(color: Colors.grey, thickness: 1),
              ),
              Column(
                children: [
                  Text(
                    "Today, 22:00",
                    style: GoogleFonts.josefinSans(fontSize: 17),
                  ),
                  Text(
                    "End Fast",
                    style: GoogleFonts.josefinSans(color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Custom arc painter (bottom-left → bottom-right)
class ArcProgressPainter extends CustomPainter {
  final double percent;

  ArcProgressPainter(this.percent);

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = 18.0;
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final startAngle = 2.14; // bottom center
    final sweepAngle = 5.14; // 180° arc (smile shape)

    // --- Shadow arc ---
    final shadowPaint =
        Paint()
          ..color = Colors.black.withOpacity(0.15)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth + 3
          ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepAngle, false, shadowPaint);

    // --- Background arc ---
    final bgPaint =
        Paint()
          ..color = Colors.grey.shade50
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepAngle, false, bgPaint);

    // --- Progress arc ---
    final progressPaint =
        Paint()
          ..color = AppColors.green
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      rect,
      startAngle,
      sweepAngle * (percent > 1 ? 1 : percent),
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
