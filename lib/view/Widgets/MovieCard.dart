import 'package:flutter/material.dart';
import 'package:movieapp/utils/AppColors.dart';
import '../../gen/assets.gen.dart'; // Import FlutterGen generated assets

class MovieCard extends StatelessWidget {
  final String imagePath;  // Path to the movie poster image
  final String title;      // Movie title
  final String rating;     // Movie rating
  final String releaseDate; // Release year
  final String duration;    // Movie duration (e.g., "1h 24m")
  final String genre;       // Genre type (e.g., "Sci-Fi")

  // Constructor to accept the necessary values for MovieCard
  MovieCard({
    required this.imagePath,
    required this.title,
    required this.rating,
    required this.releaseDate,
    required this.duration,
    required this.genre,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Poster Image
            ClipRRect(
              borderRadius: BorderRadius.circular(4.0),
              child: Image.asset(
                imagePath, // Movie poster image path
                height: 160,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 8),

            // Movie Title
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),

            // Rating
            Row(
              children: [
                Assets.icons.star2.image(
                  width: 16,
                  height: 16,
                ),
                SizedBox(width: 4),
                Text(
                  rating,
                  style: TextStyle(color: Colors.yellow, fontSize: 14),
                ),
                SizedBox(width: 8),
                Text(
                  releaseDate,
                  style: TextStyle(color: AppColors.secondaryText, fontSize: 14),
                ),
                SizedBox(width: 8),
                Text(
                  duration,
                  style: TextStyle(color: AppColors.secondaryText, fontSize: 14),
                ),
                SizedBox(width: 8),
                Text(
                  genre,
                  style: TextStyle(color: AppColors.secondaryText, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
