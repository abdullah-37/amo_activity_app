import 'dart:math';
import 'package:flutter/material.dart';

class WaterDropPainter extends CustomPainter {
  final double percent;
  final double waveValue;

  WaterDropPainter(this.percent, {required this.waveValue});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final width = size.width;
    final height = size.height;

    // Create water drop path
    final dropPath = Path();
    dropPath.moveTo(width * 0.5, height * 0.05);
    dropPath.quadraticBezierTo(
        width * 0.8, height * 0.25, width * 0.85, height * 0.55);
    dropPath.quadraticBezierTo(
        width * 0.85, height * 0.85, width * 0.5, height * 0.95);
    dropPath.quadraticBezierTo(
        width * 0.15, height * 0.85, width * 0.15, height * 0.55);
    dropPath.quadraticBezierTo(
        width * 0.2, height * 0.25, width * 0.5, height * 0.05);
    dropPath.close();

    // Draw drop outline
    paint.color = Colors.grey[300]!;
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 10;
    canvas.drawPath(dropPath, paint);

    // Fill drop background
    paint.style = PaintingStyle.fill;
    paint.color = Colors.grey[100]!;
    canvas.drawPath(dropPath, paint);

    // Draw water if percent > 0
    if (percent > 0) {
      final waterLevel = height * 0.95 - (height * 0.85 * percent);

      canvas.save();
      canvas.clipPath(dropPath);

      paint.style = PaintingStyle.fill;
      paint.color = Colors.blue[400]!;

      final waterPath = Path();
      waterPath.moveTo(0, waterLevel);

      final waveHeight = 4.0;
      final waveFrequency = 1.5;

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

      // Add wave overlay for depth effect
      paint.color = Colors.blue[600]!.withOpacity(0.3);
      final overlayPath = Path();
      overlayPath.moveTo(0, waterLevel + 3);

      for (double x = 0; x <= width; x += 1) {
        final overlayY = waterLevel +
            3 +
            sin((x / width * waveFrequency * 2 * pi) +
                (waveValue * 2 * pi + pi / 4)) *
                (waveHeight * 0.6);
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