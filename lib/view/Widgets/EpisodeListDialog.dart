import 'package:flutter/material.dart';
import 'package:movieapp/utils/AppColors.dart';
import 'EpisodeItem.dart';

class SeriesListPage extends StatelessWidget {
  final List<Map<String, String>> episodes = [
    {'title': 'The Beginning', 'image': 'assets/images/s1e1.png', },
    {'title': 'Meet the Heroes', 'image': 'assets/images/s1e2.png', },
    {'title': 'Redemption', 'image': 'assets/images/s1e3.png', },
    {'title': 'The Reckoning', 'image': 'assets/images/s1e4.png', },
    {'title': 'The Passenger', 'image': 'assets/images/s1e5.png',},
    {'title': 'The Tragedy', 'image': 'assets/images/s1e6.png',},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'The Mandalorian',
            style: TextStyle(
              decoration: TextDecoration.none,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Season 1',
            style: TextStyle(
              decoration: TextDecoration.none,
              fontSize: 14,
              color: AppColors.secondaryText,
            ),
          ),
          SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: episodes.length,
              itemBuilder: (context, index) {
                return EpisodeItem(
                  title: episodes[index]['title']!,
                  image: episodes[index]['image']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
