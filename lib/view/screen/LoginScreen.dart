import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movieapp/utils/AppColors.dart';
import '../../gen/assets.gen.dart';
import '../Custom Widgets/CustomButton.dart';
import '../Custom Widgets/CustomTextField.dart';
import 'PersonalizationScreen.dart';
import 'RegisterScreen.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Assets.icons.arrow.image(
            width: 24,
            height: 24,
            color: Colors.white,
          ),
          onPressed: () {
            Navigator.pop(context); // Default back functionality
          },
        ),
        title: Text('Login', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Skip',
              style: TextStyle(color: AppColors.secondaryText),
            ),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to Moviers',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                )
              ],
            ),
            SizedBox(height: 24.h),
            CustomTextField(
              icon: Assets.icons.message,
              hintText: 'Email',
              obscureText: false,
              controller: emailController,
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              icon: Assets.icons.lock,
              hintText: 'Password',
              obscureText: true,
              controller: passwordController,
            ),
            SizedBox(height: 16.h),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Forgot Password?',
                style: TextStyle(
                  color: AppColors.primaryText,
                  fontSize: 14,
                ),
              ),
            ),
            SizedBox(height: 24.h),
            CustomElevatedButton(
              text: 'Login',
              onPressed: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (context) =>  PersonalizationScreen()),
                );
              },
              backgroundColor: Colors.blue,
              textColor: Colors.white,
              imageWidget: null,// FlutterGen's image widget
            ),
            SizedBox(height: 16.h),
            Text('or', style: TextStyle(color: Colors.white, fontSize: 14)),
            SizedBox(height: 16.h),
            CustomElevatedButton(
              text: 'Login with Apple',
              onPressed: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (context) =>  PersonalizationScreen()),
                );
              },
              backgroundColor: Colors.white,
              textColor: Colors.black,
              imageWidget: Assets.icons.apple.image(
                width: 16,
                height: 16,
              ),
            ),
            SizedBox(height: 8.h),
            CustomElevatedButton(
              text: 'Login with Google',
              onPressed: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (context) =>  PersonalizationScreen()),
                );
              },
              isBordered: true,
              backgroundColor: Colors.black,
              textColor: Colors.white,
              imageWidget: Assets.icons.google.image(
                width: 16,
                height: 16,
              ),
            ),
            SizedBox(height: 120.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account? ",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                      MaterialPageRoute(builder: (context) =>  RegisterScreen()),
                    );
                  },
                  child: Text(
                    'Sign Up',
                    style: TextStyle(color: Colors.blue, fontSize: 14),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
