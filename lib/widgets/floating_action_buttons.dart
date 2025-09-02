import 'package:flutter/material.dart';

class FloatingActionButtons extends StatelessWidget {
  final Function(int) onAddWater;
  final VoidCallback onStartDrinking;
  final bool isDrinking;
  final int waterIntake;
  final int goal;
  final bool canAddWater;

  const FloatingActionButtons({
    super.key,
    required this.onAddWater,
    required this.onStartDrinking,
    required this.isDrinking,
    required this.waterIntake,
    required this.goal,
    required this.canAddWater,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          // Glass Icon Button
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              onPressed: canAddWater ? () => onAddWater(250) : null,
              icon: Icon(
                Icons.local_drink_outlined,
                color: canAddWater ? Colors.grey[600] : Colors.grey[400],
                size: 24,
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Main Action Button
          Expanded(
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                color: isDrinking ? Colors.white : Colors.green[400],
                borderRadius: BorderRadius.circular(30),
                border: isDrinking
                    ? Border.all(color: Colors.green[400]!, width: 2)
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextButton(
                onPressed: _getButtonAction(),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  _getButtonText(),
                  style: TextStyle(
                    color: isDrinking
                        ? Colors.green[600]
                        : Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  VoidCallback? _getButtonAction() {
    if (!canAddWater) return null;
    if (waterIntake >= goal) return null;
    if (isDrinking) return null;
    return onStartDrinking;
  }

  String _getButtonText() {
    if (!canAddWater) return "Past Date";
    if (waterIntake >= goal) return "Goal Achieved!";
    if (isDrinking) return "Drinking";
    return "Drink (200ml)";
  }
}