import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:movieapp/view/Widgets/SeriesCard.dart';
import '../../gen/assets.gen.dart';
import '../../utils/AppColors.dart';
import '../Widgets/EpisodeListDialog.dart';
import '../Widgets/MovieCard.dart';
import 'SeriesDetailScreen2.dart';

class SeriesDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final String description = '''
A Star Wars Story itself focuses on the Rebel Alliance which recruits Jyn Erso (Felicity Jones) after the formation of the Galaxy earning his living. Told there is a woman named Jyn Erso (Felicity Jones).

A rebel soldier and criminal is about to face his greatest challenge when Mon Mothma (Genevieve O'Reilly) sends him on a dangerous mission. Jyn is tasked with stealing the plans for the Death Star, the Empire's weapon of mass destruction that could destroy a planet.

With the help of rebel strongholds, swordsmen, and other troops, Jyn will become part of something very big she never thought of before.
''';

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image Section
            Container(
              height: 452,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: Assets.images.series.provider(),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0),
                          Colors.black.withOpacity(0.1),
                          Colors.black.withOpacity(0.3),
                          Colors.black.withOpacity(1),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),

                  // Back button
                  Positioned(
                    top: 40, // adjust as needed for status bar
                    left: 16,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryText.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Assets.icons.arrow.image(
                          height: 16,
                          width: 16,
                          color: AppColors.primaryText,
                        )
                      ),
                    ),
                  ),

                  // Title and info
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'The Mandalorian',
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Assets.icons.star2.image(width: 16, height: 16),
                            SizedBox(width: 4),
                            Text(
                              '8.4',
                              style: TextStyle(
                                  fontSize: 16, color: Colors.amberAccent),
                            ),
                            SizedBox(width: 16),
                            Text(
                              '2019',
                              style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.secondaryText),
                            ),
                            SizedBox(width: 16),
                            Text(
                              '1 Season',
                              style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.secondaryText),
                            ),
                            SizedBox(width: 16),
                            Text(
                              '18 Episode',
                              style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.secondaryText),
                            ),
                            SizedBox(width: 16),
                            Text(
                              'Action',
                              style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.secondaryText),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Movie Description Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'After the collapse of the Galactic Empire, chaos reigned. A reclusive shooter seeks to explore the outer regions, earning his living as a bounty hunter.',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),

            // Season Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Season 1',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      TextButton(
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent, // needed for border radius
                            builder: (context) => DraggableScrollableSheet(
                              initialChildSize: 0.9,
                              minChildSize: 0.5,
                              maxChildSize: 0.9,
                              expand: false,
                              builder: (context, scrollController) {
                                return Container(
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                                  ),
                                  padding: EdgeInsets.all(16),
                                  child: SeriesListPage(), // make sure SeriesListPage has scrollable content
                                );
                              },
                            ),
                          );
                        },
                        child: Text(
                          'View all',
                          style: TextStyle(color: Colors.blue),
                        ),
                      )


                    ],
                  ),
                  SizedBox(height: 12),
                  SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        SeriesCard(
                          imagePath: 'assets/images/s1e1.png',
                          title: 'Dune',
                        ),
                        SeriesCard(
                          imagePath: 'assets/images/s1e2.png',
                          title: 'Shang Chi',
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // Buttons Row
                  Row(
                    children: [
                      Expanded(
                        flex: 8,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(context,
                              MaterialPageRoute(builder: (context) => SeriesDetailPage2()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            minimumSize: Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Assets.icons.play2.image(height: 24, width: 24),
                              SizedBox(width: 8),
                              Text(
                                'Continue Watch S2E4',
                                style: TextStyle(color: Colors.white, fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ),


                      SizedBox(width: 8),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton(
                          onPressed: () {
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            AppColors.primaryText.withOpacity(0.12),
                            minimumSize: Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          child: Assets.icons.mark2.image(
                            height: 24,
                            width: 24,
                            color: AppColors.primaryText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}