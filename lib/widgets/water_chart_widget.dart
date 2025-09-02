// widgets/water_chart_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;

class WaterChartWidget extends StatefulWidget {
  final int selectedPeriod;

  const WaterChartWidget({
    super.key,
    required this.selectedPeriod,
  });

  @override
  State<WaterChartWidget> createState() => _WaterChartWidgetState();
}

class _WaterChartWidgetState extends State<WaterChartWidget>
    with TickerProviderStateMixin {
  late AnimationController _waveController;
  late Animation<double> _waveAnimation;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      duration: const Duration(seconds: 6), // Slower animation for calmer effect
      vsync: this,
    );
    _waveAnimation = Tween<double>(
      begin: 0,
      end: 2 * math.pi,
    ).animate(_waveController);

    _waveController.repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Chart Header
        Text(
          'Water Taken',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 5),
        Divider(
          color: Colors.grey[200],
          thickness: 1,
        ),
        const SizedBox(height: 8),

        // Chart Description
        Row(
          children: [
            Text(
              'Water is measured in mL',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const Spacer(),
            Text(
              'Weight Goal',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Custom Wave Chart - Compressed to fit with text
        SizedBox(
          height: 240, // Reduced from 280 to accommodate text elements
          child: AnimatedBuilder(
            animation: _waveAnimation,
            builder: (context, child) {
              return CustomPaint(
                painter: WaveChartPainter(
                  waveAnimation: _waveAnimation.value,
                  data: _getWaterData(),
                ),
                child: Container(),
              );
            },
          ),
        ),
      ],
    );
  }

  List<WaterData> _getWaterData() {
    return [
      WaterData('12', 1500),
      WaterData('04', 1800),
      WaterData('08', 1200),
      WaterData('12', 2200),
      WaterData('04', 1600),
      WaterData('08', 2000),
      WaterData('10', 1800),
    ];
  }
}

class WaveChartPainter extends CustomPainter {
  final double waveAnimation;
  final List<WaterData> data;

  WaveChartPainter({
    required this.waveAnimation,
    required this.data,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Chart dimensions
    final chartWidth = size.width - 60;
    final chartHeight = size.height - 60;
    final maxValue = 2500.0;

    // Draw Y-axis labels and grid lines
    _drawYAxisAndGrid(canvas, size, chartHeight);

    // Draw X-axis labels
    _drawXAxisLabels(canvas, size, chartWidth, chartHeight);

    // Create wave path
    final path = Path();
    final wavePoints = <Offset>[];

    // Calculate points for wave chart with calm waves
    for (int i = 0; i < data.length; i++) {
      final x = 40 + (chartWidth / (data.length - 1)) * i;
      final normalizedValue = data[i].amount / maxValue;
      final y = 20 + chartHeight * (1 - normalizedValue);

      // Reduced wave effect for calm, small waves with higher frequency
      final waveOffset = math.sin(waveAnimation * 2 + i * 1.5) * 2; // Higher frequency, smaller amplitude
      wavePoints.add(Offset(x, y + waveOffset));
    }

    // Create smooth curve through points
    if (wavePoints.isNotEmpty) {
      path.moveTo(40, 20 + chartHeight); // Start from bottom left

      // Add curve to first point
      path.lineTo(wavePoints[0].dx, 30 + chartHeight);
      path.lineTo(wavePoints[0].dx, wavePoints[0].dy);

      // Create smooth curves between points
      for (int i = 0; i < wavePoints.length - 1; i++) {
        final current = wavePoints[i];
        final next = wavePoints[i + 1];

        final controlPoint1 = Offset(
          current.dx + (next.dx - current.dx) * 0.3,
          current.dy,
        );
        final controlPoint2 = Offset(
          current.dx + (next.dx - current.dx) * 0.7,
          next.dy,
        );

        path.cubicTo(
          controlPoint1.dx, controlPoint1.dy,
          controlPoint2.dx, controlPoint2.dy,
          next.dx, next.dy,
        );
      }

      // Close the path at bottom
      final lastPoint = wavePoints.last;
      path.lineTo(lastPoint.dx, 20 + chartHeight);
      path.lineTo(40, 20 + chartHeight);
      path.close();

      // Create calmer wave gradient
      final rect = Rect.fromLTWH(40, 20, chartWidth, chartHeight);
      final gradient = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF1D98F1).withOpacity(0.8),
          const Color(0xFF1D98F1).withOpacity(0.4),
          const Color(0xFFFCFEFF).withOpacity(0.2),
        ],
        stops: const [0.0, 0.6, 1.0],
      );

      paint.shader = gradient.createShader(rect);
      canvas.drawPath(path, paint);

      // Draw calmer wave line on top
      final linePaint = Paint()
        ..color = const Color(0xFF1976D2)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;

      final linePath = Path();
      if (wavePoints.isNotEmpty) {
        linePath.moveTo(wavePoints[0].dx, wavePoints[0].dy);

        for (int i = 0; i < wavePoints.length - 1; i++) {
          final current = wavePoints[i];
          final next = wavePoints[i + 1];

          final controlPoint1 = Offset(
            current.dx + (next.dx - current.dx) * 0.3,
            current.dy,
          );
          final controlPoint2 = Offset(
            current.dx + (next.dx - current.dx) * 0.7,
            next.dy,
          );

          linePath.cubicTo(
            controlPoint1.dx, controlPoint1.dy,
            controlPoint2.dx, controlPoint2.dy,
            next.dx, next.dy,
          );
        }
      }

      canvas.drawPath(linePath, linePaint);

      // Add very subtle inner waves
      _drawInnerWaves(canvas, size, chartWidth, chartHeight, rect);
    }
  }

  void _drawYAxisAndGrid(Canvas canvas, Size size, double chartHeight) {
    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    final gridPaint = Paint()
      ..color = Colors.grey[200]!
      ..strokeWidth = 1;

    for (int i = 0; i <= 5; i++) {
      final value = (2500 - (2500 / 5) * i).toInt();
      final y = 20 + (chartHeight / 5) * i;

      // Draw grid line
      canvas.drawLine(
        Offset(40, y),
        Offset(size.width - 20, y),
        gridPaint,
      );

      // Draw Y-axis label
      textPainter.text = TextSpan(
        text: value.toString(),
        style: GoogleFonts.inter(
          fontSize: 12,
          color: Colors.black,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(5, y - 8));
    }
  }

  void _drawXAxisLabels(Canvas canvas, Size size, double chartWidth, double chartHeight) {
    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    final xLabels = ['12', '04', '08', '12', '04', '08', '10'];

    for (int i = 0; i < xLabels.length; i++) {
      final x = 40 + (chartWidth / (xLabels.length - 1)) * i;
      final y = 20 + chartHeight + 10;

      textPainter.text = TextSpan(
        text: xLabels[i],
        style: GoogleFonts.inter(
          fontSize: 12,
          color: Colors.black,
        ),
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, y),
      );
    }
  }

  void _drawInnerWaves(Canvas canvas, Size size, double chartWidth, double chartHeight, Rect rect) {
    final wavePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = const Color(0xFF1D98F1).withOpacity(0.2);

    // Draw very subtle internal wave lines - much calmer
    for (int wave = 1; wave <= 2; wave++) { // Reduced from 3 to 2 waves
      final wavePath = Path();
      final waveHeight = chartHeight / 8; // Reduced wave section height
      final baseY = 20 + chartHeight - (waveHeight * wave);

      for (double x = 40; x <= 40 + chartWidth; x += 2) { // Smoother rendering
        final waveY = baseY +
            math.sin((x - 40) / 40 + waveAnimation * 0.8 + wave * 2.0) * 1.5 * // Shorter wavelength (40 instead of 80), smaller amplitude (1.5)
                math.exp(-(wave - 1) * 0.4); // Gentler fade

        if (x == 40) {
          wavePath.moveTo(x, waveY);
        } else {
          wavePath.lineTo(x, waveY);
        }
      }

      canvas.drawPath(wavePath, wavePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class WaterData {
  final String time;
  final double amount;

  WaterData(this.time, this.amount);
}