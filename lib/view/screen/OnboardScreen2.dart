import 'package:flutter/material.dart';
import '../../gen/assets.gen.dart';
import '../../utils/AppColors.dart';
import '../Widgets/DotIndicator.dart';
import 'LoginScreen.dart';

class OnboardScreen2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.secondary,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Assets.icons.logo.image(
          height: 30, // Fixed height
        ),
        centerTitle: true,
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(context,
                MaterialPageRoute(builder: (context) =>  OnboardScreen2()),
              );
            },
            child: Text(
              'Skip',
              style: TextStyle(
                fontSize: 14, // Fixed font size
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
          SizedBox(height: 100),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Assets.images.onboard4.image(height: 240),
            ],
          ),
          SizedBox(height: 70),
          Text(
            'Watch Your Best Movies in One App',
            style: TextStyle(
              fontSize: 16, // Fixed font size
              fontWeight: FontWeight.w700,
              color: AppColors.primaryText,
            ),
          ),
          Text(
            'Unlimited access to millions of new and ',
            style: TextStyle(
              fontSize: 14, // Fixed font size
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
          SizedBox(height: 70),
          DotIndicator(
            activeIndex: 2, // The index of the active dot (0, 1, 2, etc.)
          ),
          SizedBox(height: 50),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryText.withOpacity(0.12), // Button background color
                  minimumSize: Size(155, 48), // Width and height
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: Text(
                  'Get Started',
                  style: TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(width: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: Size(155, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),

                ),
                child: Text(
                  'Login',
                  style: TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          )

        ],
      ),
    );
  }
}
