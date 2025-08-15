import 'package:flutter/material.dart';
import 'package:movieapp/utils/AppColors.dart';
import '../../gen/assets.gen.dart';

class CategoryCard extends StatelessWidget {
  final String genre;
  final String image; // The image passed as a path (local or network)
  final int likes;
  final bool isSelected; // Track if the card is selected
  final VoidCallback onTap; // Tap callback to handle selection

  const CategoryCard({
    super.key,
    required this.genre,
    required this.image,
    required this.likes,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // Handle card tap
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with border
          Container(
            width: 158,
            height: 158,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.transparent,
                width: 2,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                Image.asset(
                  image,
                  fit: BoxFit.cover,
                  width: 158,
                  height: 158,
                ),
                if (isSelected)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Assets.icons.tick.image(
                      width: 24,
                      height: 24,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Genre and Likes info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  genre,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Assets.icons.a2User.image(width: 16, height: 16),
                    const SizedBox(width: 6),
                    Text(
                      '$likes like${likes > 1 ? 's' : ''} this',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
