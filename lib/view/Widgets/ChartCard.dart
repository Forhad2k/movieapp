import 'package:flutter/material.dart';
import '../../utils/AppColors.dart';

class ChartCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String rating;
  final String releaseDate;
  final String duration;

  const ChartCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.rating,
    required this.releaseDate,
    required this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4.0),
          child: Image.asset(
            imagePath,
            width: double.infinity,
            height: 237, // fixed image height
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 8),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4),
        Row(
          children: [
            Icon(Icons.star, color: Colors.yellow, size: 14), // Increased icon size for better visibility
            SizedBox(width: 4),
            Text(rating, style: TextStyle(color: Colors.yellow, fontSize: 12)), // Slightly increased font size for better readability
            SizedBox(width: 8),
            Text(releaseDate, style: TextStyle(color: AppColors.secondaryText, fontSize: 12)), // Increased font size for better readability
            SizedBox(width: 8),
            Text(duration, style: TextStyle(color: AppColors.secondaryText, fontSize: 12)), // Increased font size for better readability
          ],
        ),
      ],
    );
  }
}
