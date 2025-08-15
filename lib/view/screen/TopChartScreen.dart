
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../Controller/BottomNavController.dart';
import '../../gen/assets.gen.dart';
import '../../utils/AppColors.dart';
import '../Widgets/ChartCard.dart';
import '../Widgets/bottom_navbar.dart';

class TopChartScreen extends StatelessWidget {
  const TopChartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Movie data
    final BottomNavController bottomNavController = Get.put(BottomNavController());
    final movies = [
      {
        'image': 'assets/images/top1.png',
        'title': 'Legends',
        'rating': '8.4',
        'releaseDate': '2019',
        'duration': '3h 1m',
      },
      {
        'image': 'assets/images/top2.png',
        'title': 'The Good Dinosaur',
        'rating': '8.8',
        'releaseDate': '2010',
        'duration': '2h 28m',
      },
      {
        'image': 'assets/images/top3.png',
        'title': 'Soul',
        'rating': '9.0',
        'releaseDate': '2008',
        'duration': '2h 32m',
      },
      {
        'image': 'assets/images/top4.png',
        'title': 'Brave',
        'rating': '8.6',
        'releaseDate': '2014',
        'duration': '2h 49m',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: AppColors.secondary,
        leading: IconButton(
          icon: Assets.icons.arrow.image(
            width: 24,
            height: 24,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text('Top Chart', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () {
              // Handle skip action
            },
            child: Text(
              'Skip',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Wrap(
          spacing: 8, // horizontal spacing
          runSpacing: 8, // vertical spacing
          children: movies.map((movie) {
            return SizedBox(
              width: (MediaQuery.of(context).size.width - 36) / 2,
              child: ChartCard(
                imagePath: movie['image']!,
                title: movie['title']!,
                rating: movie['rating']!,
                releaseDate: movie['releaseDate']!,
                duration: movie['duration']!,
              ),
            );
          }).toList(),
        ),
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}
