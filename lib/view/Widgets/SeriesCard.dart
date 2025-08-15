import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:movieapp/utils/AppColors.dart';
import '../../gen/assets.gen.dart'; // Import FlutterGen generated assets

class SeriesCard extends StatelessWidget {
  final String imagePath;  // Path to the movie poster image
  final String title;      // Movie title

  // Constructor to accept the necessary values for MovieCard
  SeriesCard({
    required this.imagePath,
    required this.title,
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
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.asset(
                    imagePath, // Movie poster image path
                    height: 160,
                    fit: BoxFit.cover,
                  ),
                ),
                // Play button with blur background
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipOval(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.3),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                    Assets.icons.play3.image(
                      height: 24,
                      width: 24,
                      color: Colors.white,
                    ),
                  ],
                ),
              ],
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
          ],
        ),
      ),
    );
  }
}
