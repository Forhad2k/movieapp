import 'dart:ui';

import 'package:flutter/material.dart';

import '../../gen/assets.gen.dart';
import '../../utils/AppColors.dart';

class EpisodeItem extends StatelessWidget {
  final String title;
  final String image;

  EpisodeItem({
    required this.title,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.secondary,
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 120,
                height: 80,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                  ),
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
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                  Assets.icons.play3.image(
                    height: 12,
                    width: 12,
                    color: Colors.white,
                  ),
                ],
              ),
            ],
          ),

          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Episode: $title',
                  style: TextStyle(color: AppColors.primaryText, fontSize: 16),
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
    );
  }
}
