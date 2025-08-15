import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:movieapp/utils/AppColors.dart';
import 'package:movieapp/view/screen/TopChartScreen.dart';
import '../../Controller/BottomNavController.dart';
import '../../gen/assets.gen.dart'; // FlutterGen generated assets
import '../Widgets/DotIndicator.dart';
import '../Widgets/MovieCard.dart';
import '../Widgets/PopularStar.dart';
import '../Widgets/bottom_navbar.dart';
import 'MovieDetailScreen.dart';
import 'SeriesDetailScreen.dart'; // MovieCard widget

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final BottomNavController bottomNavController = Get.put(BottomNavController());
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: SingleChildScrollView(  // Make the entire screen scrollable
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Poster Section with Gradient
            Container(
              height: 452,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: Assets.images.hero.provider(), // Correct ImageProvider
                  fit: BoxFit.cover, // Make sure the image covers the space
                ),
              ),
              child: Stack(
                children: [
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0), // Dark transparent color
                          Colors.black.withOpacity(0.1), // Dark transparent color
                          Colors.black.withOpacity(0.1), // Dark transparent color
                          Colors.black.withOpacity(0.3), // Dark transparent color
                          Colors.black.withOpacity(1), // Lighter transparent color
                          Colors.black.withOpacity(1), // Lighter transparent color
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  // Content inside the image
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rogue One: A Star Wars Story',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        Row(
                          children: [
                            Assets.icons.star2.image(
                              width: 16,
                              height: 16,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '8.4',
                              style: TextStyle(fontSize: 16, color: Colors.amberAccent),
                            ),
                            SizedBox(width: 16),
                            Text(
                              '2016  1h54m  Sci-Fi',
                              style: TextStyle(fontSize: 14, color: AppColors.secondaryText),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            // First Button (80% width)
                            Expanded(
                              flex: 8, // First button takes 80% of the width
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(context,
                                   MaterialPageRoute(builder:(context) => MovieDetailPage()),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  minimumSize: Size(double.infinity, 48),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4), // Adjust the border radius here
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Assets.icons.play2.image(
                                      height: 24,
                                      width: 24,
                                    ),
                                    SizedBox(width: 8,),
                                    Text('Watch Movie', style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    )),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 8), // Space between the buttons
                            // Second Button (20% width)
                            Expanded(
                              flex: 2, // Second button takes 20% of the width
                              child: ElevatedButton(
                                onPressed: () {
                                  // Handle Watch Movie button click
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryText.withOpacity(0.12),
                                  minimumSize: Size(double.infinity, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4), // Adjust the border radius here
                                  ),
                                ),
                                child: Assets.icons.mark2.image(
                                  height: 24,
                                  width: 24,
                                  color: AppColors.primaryText,
                                  scale: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Top Charts Section
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.0),  // Adding horizontal margin
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),  // Padding for inner content
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Top Charts',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(context,
                              MaterialPageRoute(builder: (context) => TopChartScreen()),
                            );
                          },
                          child: Text(
                            'View all',
                            style: TextStyle(color: Colors.blue),  // Customize the color as needed
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  // Horizontal Scroll for Top Charts
                  SizedBox(
                    height: 250,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        MovieCard(
                          imagePath: 'assets/images/Dune.png',
                          title: 'Dune',
                          rating: '8.9',
                          releaseDate: '2021',
                          duration: '2h 35m',
                          genre: 'Sci-Fi',
                        ),
                        MovieCard(
                          imagePath: 'assets/images/ShangChi.png',
                          title: 'Shang Chi',
                          rating: '8.4',
                          releaseDate: '2021',
                          duration: '2h 12m',
                          genre: 'Action',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

// Weekly Highlight Section
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.0),  // Adding horizontal margin
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title for Weekly Highlight
                    Text(
                      'Weekly Highlight',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    SizedBox(height: 12),

                    // Movie Poster Image
                    Assets.images.suicideSquad.image(
                      height: 186,
                    ),
                    SizedBox(height: 8),

                    // Movie Title
                    Text(
                      'Suicide Squad', // Movie title
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),

                    // Rating, Year, Duration, and Genre
                    Row(
                      children: [
                        Assets.icons.star2.image(
                          width: 16,
                          height: 16,
                        ),
                        SizedBox(width: 4),
                        Text(
                          "7.5",
                          style: TextStyle(color: Colors.yellow, fontSize: 14),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "2015",
                          style: TextStyle(color: AppColors.secondaryText, fontSize: 14),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "1h 50m",
                          style: TextStyle(color: AppColors.secondaryText, fontSize: 14),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Sci-Fi",
                          style: TextStyle(color: AppColors.secondaryText, fontSize: 14),
                        ),
                      ],
                    ),
                    SizedBox(height: 12,),
                    // Dot Indicator
                    SizedBox(height: 12), // Space between movie details and dot indicator
                    DotIndicator(
                      activeIndex: 0,
                    ),
                    SizedBox(height: 12,),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.0),  // Adding horizontal margin
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title for Weekly Highlight
                    Text(
                      'Series',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    SizedBox(height: 12),

                    // Movie Poster Image
                    GestureDetector(
                      onTap: () {
                        Get.to(() => SeriesDetailPage());
                      },
                      child: SizedBox(
                        height: 186,
                        width: double.infinity, // fills parent
                        child: Assets.images.series.image(
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                      ),
                    ),

                    SizedBox(height: 8),

                    // Movie Title
                    Text(
                      'The Mandalorian',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),

                    // Rating, Year, Duration, and Genre
                    Row(
                      children: [
                        Assets.icons.star2.image(
                          width: 16,
                          height: 16,
                        ),
                        SizedBox(width: 4),
                        Text(
                          "7.5",
                          style: TextStyle(color: Colors.yellow, fontSize: 14),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "2015",
                          style: TextStyle(color: AppColors.secondaryText, fontSize: 14),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "1h 50m",
                          style: TextStyle(color: AppColors.secondaryText, fontSize: 14),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Sci-Fi",
                          style: TextStyle(color: AppColors.secondaryText, fontSize: 14),
                        ),
                      ],
                    ),
                    SizedBox(height: 12,),
                    // Dot Indicator
                    SizedBox(height: 12), // Space between movie details and dot indicator
                    DotIndicator(
                      activeIndex: 0,
                    ),
                    SizedBox(height: 12,),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16,),
              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Popular Star',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  SizedBox(height: 12),
                  SizedBox(
                    height: 180,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          PopularStar(
                            imagePath: 'assets/images/Chris Evans.png',
                            name: 'Chris Evans',
                          ),
                          PopularStar(
                            imagePath: 'assets/images/Robert Downey.png',
                            name: 'Robert Downey',
                          ),
                          PopularStar(
                            imagePath: 'assets/images/Emma Watson.png',
                            name: 'Emma Watson',
                          ),
                          PopularStar(
                            imagePath: 'assets/images/Emma Stone.png',
                            name: 'Emma Stone',
                          ),
                        ],
                      ),
                    )
                  ),
                ],
              )
            )

          ],
        ),
      ),
      bottomNavigationBar: const BottomNavBar(),

    );
  }
}
