import 'package:flutter/material.dart';
import 'package:movieapp/utils/AppColors.dart'; // For your color constants

class DotIndicator extends StatelessWidget {
  final int activeIndex; // The index of the active dot

  // Constants for the number of dots and sizes
  static const int dotCount = 3;  // Total number of dots
  static const double activeSize = 8.0; // Size of the active dot
  static const double inactiveSize = 4.0; // Size of the inactive dots
  static final Color activeColor = AppColors.primary; // Color for active dot
  static final Color inactiveColor = AppColors.secondaryText; // Color for inactive dots

  const DotIndicator({
    Key? key,
    required this.activeIndex,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(dotCount, (index) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: index == activeIndex ? activeSize : inactiveSize,
              width: 4,
              decoration: BoxDecoration(
                color: index == activeIndex ? activeColor : inactiveColor,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            SizedBox(width: 12),  // Add space between dots, except the last one
          ],
        );
      }),
    );
  }
}
