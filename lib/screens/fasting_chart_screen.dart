import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/fasting_chart_widget.dart';
import '../widgets/water_chart_widget.dart';
import '../widgets/water_tracker.dart';
import '../widgets/daily_summary.dart';

class FastingChartScreen extends StatefulWidget {
  const FastingChartScreen({super.key});

  @override
  State<FastingChartScreen> createState() => _FastingChartScreenState();
}

class _FastingChartScreenState extends State<FastingChartScreen>
    with SingleTickerProviderStateMixin {
  int selectedPeriod = 0; // 0: Daily, 1: Weekly, 2: Monthly
  int selectedCategory = 0; // 0: Fasting, 1: Water

  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(-1.0, 0.0),
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Daily Summary',
          style: GoogleFonts.inter(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.black),
            onPressed: () {
              // Handle settings action
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Period Selection (Daily, Weekly, Monthly)
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                children: [
                  _buildPeriodButton('Daily', 0),
                  _buildPeriodButton('Weekly', 1),
                  _buildPeriodButton('Monthly', 2),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Category Selection (Fasting, Water)
            Row(
              children: [
                Expanded(
                  child: _buildCategoryButton(
                    'Fasting',
                    Icons.schedule,
                    0,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildCategoryButton(
                    'Water',
                    Icons.water_drop,
                    1,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Chart Section with Animation
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Chart title and legend based on selected category
                  if (selectedCategory == 0) ...[
                    Text(
                      'Fasting Chart',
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
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: Color(0xFF4CAF50),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Selected',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(width: 20),
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Weight Goal',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                  ],

                  // Animated Chart Container
                  SizedBox(
                    height: 330,
                    child: Stack(
                      children: [
                        // Fasting Chart
                        SlideTransition(
                          position: selectedCategory == 1 ? _slideAnimation :
                          Tween<Offset>(begin: Offset.zero, end: Offset.zero)
                              .animate(_animationController),
                          child: selectedCategory == 0
                              ? FastingChartWidget(
                            selectedPeriod: selectedPeriod,
                            selectedCategory: selectedCategory,
                          )
                              : Container(),
                        ),

                        // Water Chart
                        SlideTransition(
                          position: selectedCategory == 0 ?
                          Tween<Offset>(begin: const Offset(1.0, 0.0), end: const Offset(1.0, 0.0))
                              .animate(_animationController) :
                          Tween<Offset>(begin: const Offset(1.0, 0.0), end: Offset.zero)
                              .animate(_animationController),
                          child: selectedCategory == 1
                              ? WaterChartWidget(
                            selectedPeriod: selectedPeriod,
                          )
                              : Container(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Water Tracker Widget
            const WaterTracker(
              initialIntake: 5,
              goal: 8,
            ),

            const SizedBox(height: 20),

            // Daily Summary Widget
            const DailySummary(),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodButton(String title, int index) {
    final isSelected = selectedPeriod == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedPeriod = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF4CAF50) : Colors.transparent,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: isSelected ? Colors.white : Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryButton(String title, IconData icon, int index) {
    final isSelected = selectedCategory == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = index;
        });

        // Trigger animation based on selection
        if (index == 1) {
          // Water selected - slide fasting out to left
          _animationController.forward();
        } else {
          // Fasting selected - slide water out to right
          _animationController.reverse();
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4CAF50) : const Color(0xFF77FFAE),
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: isSelected ? const Color(0xFF4CAF50) : const Color(0xFF4CAF50),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : const Color(0xFF4CAF50),
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.inter(
                color: isSelected ? Colors.white : const Color(0xFF4CAF50),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}