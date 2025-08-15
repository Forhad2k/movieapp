import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movieapp/utils/AppColors.dart';
import 'package:movieapp/view/screen/HomeScreen.dart';
import '../../Controller/PersonalizationController.dart';
import '../../gen/assets.gen.dart';
import '../Custom Widgets/CustomCard.dart';
import '../../models/genre.dart';

class PersonalizationScreen extends StatelessWidget {
  final PersonalizationController controller = Get.put(PersonalizationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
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
        title: Text('Personalization', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () {
              // Handle skip action
            },
            child: Text(
              'Skip',
              style: TextStyle(color: AppColors.secondaryText),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Display the number of selected cards
            Obx(() {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
              Text(
              'Choose your genre',
                style: TextStyle(fontSize: 14, color: Colors.white),
              ),
                Text(
              '${controller.selectedCount} from 6',
                style: TextStyle(fontSize: 14, color: AppColors.primary),
              )
                ],
              );
            }),
            SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemCount: controller.genres.length,
                itemBuilder: (context, index) {
                  Genre genre = controller.genres[index];

                  return Obx(() {
                    return CategoryCard(
                      genre: genre.name,
                      image: genre.image,
                      likes: genre.likes,
                      isSelected: genre.isSelected.value,
                      onTap: () {
                        controller.toggleSelection(index); // Toggle selection on tap
                      },
                    );
                  });
                },
              ),
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: AppColors.secondary,
                    spreadRadius: 40,
                    blurRadius: 20,
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 15,
                  shadowColor: Colors.black.withOpacity(0.3),
                ),
                child: Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.primaryText,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
