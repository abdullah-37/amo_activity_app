import 'dart:math';
import 'package:flutter/material.dart';
import '../painters/water_drop_painter.dart';

class WaterDropWidget extends StatelessWidget {
  final int currentIntake;
  final int goal;
  final double percent;
  final AnimationController waveController;

  const WaterDropWidget({
    super.key,
    required this.currentIntake,
    required this.goal,
    required this.percent,
    required this.waveController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Water Drop Animation
          SizedBox(
            width: 200,
            height: 200,
            child: AnimatedBuilder(
              animation: waveController,
              builder: (context, _) {
                return CustomPaint(
                  size: const Size(200, 220),
                  painter: WaterDropPainter(
                    percent,
                    waveValue: waveController.value,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "$currentIntake",
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: 'Josefin Sans',
                ),
              ),
              const SizedBox(width: 5),
              Text(
                "mL",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Josefin Sans',
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Daily goal:",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontFamily: 'Josefin Sans',
                ),
              ),
              Text(
                " $goal mL",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: 'Josefin Sans',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}