import 'package:flutter/material.dart';

class PopularStar extends StatelessWidget {
  final String imagePath;  // Path to the movie poster image
  final String name;      // Movie title
      // Genre type (e.g., "Sci-Fi")

  // Constructor to accept the necessary values for MovieCard
  PopularStar({
    required this.imagePath,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Movie Poster Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(
              imagePath, // Movie poster image path
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 10),

          // Movie Title
          Text(
            name,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),

        ],
      ),
    );
  }
}
