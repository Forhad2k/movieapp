import 'package:flutter/material.dart';
import '../../gen/assets.gen.dart';
import '../../utils/AppColors.dart';
import '../Widgets/DotIndicator.dart';
import 'OnboardScreen2.dart';

class OnboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.secondary,
        elevation: 0,
        title: Assets.icons.logo.image(
          height: 30,
        ),
        centerTitle: true,
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(context,
                MaterialPageRoute(builder: (context) => OnboardScreen2()),
              );
            },
            child: Text(
              'Skip',
              style: TextStyle(
                fontSize: 14,
                fontFamily: 'helveticaNeue',
                color: AppColors.secondaryText,
              ),
            ),
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(Colors.transparent),
              foregroundColor: MaterialStateProperty.all(Colors.white),
              elevation: MaterialStateProperty.all(0),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 150),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Assets.images.onboard1.image(height: 136),
              SizedBox(width: 8),
              Assets.images.onboard2.image(height: 186),
              SizedBox(width: 8),
              Assets.images.onboard3.image(height: 136),
            ],
          ),
          SizedBox(height: 80),
          Text(
            'Watch Your Best Movies in One App',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryText,
            ),
          ),
          Text(
            'Unlimited access to millions of new and ',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppColors.secondaryText,
            ),
          ),
          Text(
            'quality movies just for you',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.secondaryText,
            ),
          ),
          SizedBox(height: 80),
          DotIndicator(
            activeIndex: 0, // The index of the active dot (0, 1, 2, etc.)
          ),
        ],
      ),
    );
  }
}
