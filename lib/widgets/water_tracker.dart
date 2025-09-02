import 'package:flutter/material.dart';
import 'dart:math';

import '../screens/water_tracker_screen.dart';
import '../utils/app_colors.dart';

class WaterTracker extends StatefulWidget {
  final dynamic goal;

  const WaterTracker({super.key, required int initialIntake, required this. goal});

  @override
  State<WaterTracker> createState() => _WaterTrackerState();
}

class _WaterTrackerState extends State<WaterTracker>
    with SingleTickerProviderStateMixin {
  int waterIntake = 1500;
  final int goal = 2500;

  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    // Initialize wave animation controller
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  void addWater() {
    setState(() {
      if (waterIntake + 250 <= goal) waterIntake += 250;
    });
  }

  void removeWater() {
    setState(() {
      if (waterIntake - 250 >= 0) waterIntake -= 250;
    });
  }

  @override
  Widget build(BuildContext context) {
    double percent = waterIntake / goal;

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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Water Tracker",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WaterTrackerScreen(
                        goal: goal,
                        initialIntake: waterIntake,
                      ), // navigate to new screen
                    ),
                  );
                },
                child: const Icon(
                  Icons.arrow_forward,
                  color: Color(0xFF4CAF50),
                  size: 20,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Divider(
            color: Colors.grey.shade300,
            thickness: 1,
          ),

          /// Info + Drop + Buttons
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Water info on the left
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$waterIntake mL",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "/ $goal mL",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "${(percent * 100).toInt()}% completed",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 5),

              /// Remove button
              _roundBtn(Icons.remove, removeWater),

              /// Water Drop Container
              SizedBox(
                width: 85,
                height: 100,
                child: AnimatedBuilder(
                  animation: _waveController,
                  builder: (context, _) {
                    return CustomPaint(
                      size: const Size(70, 100),
                      painter: WaterDropPainter(
                        percent,
                        waveValue: _waveController.value,
                      ),
                    );
                  },
                ),
              ),

              /// Add button
              _roundBtn(Icons.add, addWater),
            ],
          ),
        ],
      ),
    );
  }

  /// Circle Button Widget
  Widget _roundBtn(IconData icon, VoidCallback onTap) {
    return Container(
      height: 45,
      width: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.blue, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        onPressed: onTap,
        icon: Icon(icon, color: Colors.blue, size: 30),
        constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
        padding: EdgeInsets.zero,
      ),
    );
  }
}

/// Custom water drop painter
class WaterDropPainter extends CustomPainter {
  final double percent;
  final double waveValue;

  WaterDropPainter(this.percent, {required this.waveValue});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final width = size.width;
    final height = size.height;

    /// Create expanded water drop shape with semi-circular bottom
    final dropPath = Path();
    dropPath.moveTo(width * 0.5, height * 0.05);

    // Right side
    dropPath.quadraticBezierTo(
        width * 0.8, height * 0.25, width * 0.85, height * 0.55);
    dropPath.quadraticBezierTo(
        width * 0.85, height * 0.85, width * 0.5, height * 0.95);

    // Semi-circular bottom
    dropPath.arcToPoint(
      Offset(width * 0.5, height * 0.95),
      radius: Radius.circular(width * 0.5),
      clockwise: false,
    );

    // Left side
    dropPath.quadraticBezierTo(
        width * 0.15, height * 0.85, width * 0.15, height * 0.55);
    dropPath.quadraticBezierTo(
        width * 0.2, height * 0.25, width * 0.5, height * 0.05);
    dropPath.close();

    /// Draw outline
    paint.color = Colors.grey.shade300;
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;
    canvas.drawPath(dropPath, paint);

    /// Water fill with wave animation
    if (percent > 0) {
      final waterLevel = height * 0.95 - (height * 0.85 * percent);

      canvas.save();
      canvas.clipPath(dropPath);

      paint.style = PaintingStyle.fill;
      paint.color = const Color(0xFF2196F3);

      // Wave base
      final waterPath = Path();
      waterPath.moveTo(0, waterLevel);

      final waveHeight = 2.0;
      final waveFrequency = 1.0;

      for (double x = 0; x <= width; x += 1) {
        final waveY = waterLevel +
            sin((x / width * waveFrequency * 2 * pi) +
                (waveValue * 2 * pi)) *
                waveHeight;
        waterPath.lineTo(x, waveY);
      }

      waterPath.lineTo(width, height);
      waterPath.lineTo(0, height);
      waterPath.close();
      canvas.drawPath(waterPath, paint);

      // Wave overlay for depth
      paint.color = const Color(0xFF1976D2).withOpacity(0.3);
      final overlayPath = Path();
      overlayPath.moveTo(0, waterLevel + 5);

      for (double x = 0; x <= width; x += 1) {
        final overlayY = waterLevel +
            5 +
            sin((x / width * waveFrequency * 2 * pi) +
                (waveValue * 2 * pi + pi / 4)) *
                (waveHeight * 0.5);
        overlayPath.lineTo(x, overlayY);
      }

      overlayPath.lineTo(width, height);
      overlayPath.lineTo(0, height);
      overlayPath.close();
      canvas.drawPath(overlayPath, paint);

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant WaterDropPainter oldDelegate) =>
      oldDelegate.percent != percent || oldDelegate.waveValue != waveValue;
}
