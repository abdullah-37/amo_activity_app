import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FastingChartWidget extends StatelessWidget {
  final int selectedPeriod;
  final int selectedCategory;

  const FastingChartWidget({
    super.key,
    required this.selectedPeriod,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    // Sample data
    final List<double> fastingData = [6.0, 7.0, 5.0, 6.5, 7.5, 6.0, 8.0];
    final List<String> days = ['16', '17', '18', '19', '20', '21', '22'];
    const double maxValue = 8.0;

    // Colors for bars (matching your design)
    final List<Color> barColors = [
      const Color(0xFF77FFAE), // Light green
      const Color(0xFF4CAF50), // Dark green
      const Color(0xFF77FFAE), // Light green
      const Color(0xFF77FFAE), // Light green
      const Color(0xFF77FFAE), // Light green
      const Color(0xFF77FFAE), // Light green
      const Color(0xFF77FFAE), // Light green
    ];

    return Column(
      children: [
        // Chart area - compressed to minimize container size
        SizedBox(
          height: 280, // Fixed height to match water chart
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Y-axis labels
              const SizedBox(
                width: 20,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('7'),
                    Text('6'),
                    Text('5'),
                    Text('4'),
                    Text('2'),
                    Text('0'),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Chart bars - takes remaining width
              Expanded(
                child: Column(
                  children: [
                    // Bars section - uses most available space
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(
                          fastingData.length,
                              (index) => _buildBar(
                            fastingData[index],
                            maxValue,
                            barColors[index],
                            240, // Adjusted height for bars
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // X-axis labels - minimal space
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: days
                          .map((day) => Text(day, style: _labelStyle()))
                          .toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBar(double value, double maxValue, Color color, double maxHeight) {
    final barHeight = (value / maxValue) * maxHeight;
    return Container(
      width: 30,
      height: barHeight,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withOpacity(0.8),
            color,
          ],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
    );
  }

  TextStyle _labelStyle() {
    return GoogleFonts.inter(
      fontSize: 12,
      color: Colors.grey[600],
    );
  }
}