import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/AppColors.dart'; // Import the generated assets from flutter_gen

class CustomElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final Widget? imageWidget; // Optional image widget
  final bool isBordered; // Condition to apply border

  CustomElevatedButton({
    required this.text,
    required this.onPressed,
    required this.backgroundColor,
    required this.textColor,
    this.imageWidget, // The image widget is now optional
    this.isBordered = false, // Default value for no border
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        minimumSize: Size(double.infinity, 48), // Make button take full width
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: isBordered
              ? BorderSide(color: AppColors.primaryText.withOpacity(0.24)) // Apply the border color if isBordered is true
              : BorderSide.none, // No border if isBordered is false
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center, // Center content
        children: [
          if (imageWidget != null) // Check if the imageWidget is provided
            Padding(
              padding: const EdgeInsets.only(right: 8.0), // Space between image and text
              child: imageWidget, // Display the widget passed as image
            ),
          Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
