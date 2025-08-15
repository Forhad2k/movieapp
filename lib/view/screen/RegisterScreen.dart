import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movieapp/utils/AppColors.dart';
import 'package:movieapp/view/screen/OTPScreeen.dart';
import '../../gen/assets.gen.dart';
import '../Custom Widgets/CustomButton.dart';
import '../Custom Widgets/CustomTextField.dart';
import 'PersonalizationScreen.dart';

class RegisterScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController date = TextEditingController();

  RegisterScreen({super.key});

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
            Navigator.pop(context);
          },
        ),
        title: Text('Register', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Skip',
              style: TextStyle(color: AppColors.secondaryText),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Create New Account',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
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
            CustomTextField(
              icon: Assets.icons.lock,
              hintText: 'New Password',
              obscureText: true,
              controller: newPasswordController,
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              icon: Assets.icons.calendar,
              hintText: 'DD/MM/YYYY',
              obscureText: false,
              controller: date,
            ),
            SizedBox(height: 16.h),
            CustomElevatedButton(
              text: 'Login',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OTPVerificationScreen()),
                );
              },
              backgroundColor: Colors.blue,
              textColor: Colors.white,
              imageWidget: null,
            ),
            SizedBox(height: 16.h),
            Text('or', style: TextStyle(color: Colors.white, fontSize: 14)),
            SizedBox(height: 16.h),
            CustomElevatedButton(
              text: 'Login with Apple',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PersonalizationScreen()),
                );
              },
              backgroundColor: Colors.white,
              textColor: Colors.black,
              imageWidget: Assets.icons.apple.image(
                width: 16,
                height: 16,
              ),
            ),
            SizedBox(height: 16.h),
            CustomElevatedButton(
              text: 'Login with Google',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PersonalizationScreen()),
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
            Spacer(), // This will push the last content to the bottom
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                Text('By creating an account, you agree to our ', style: TextStyle(fontSize: 16, color: Colors.grey)),
                GestureDetector(
                  onTap: () { print('Privacy Policy tapped'); },
                  child: Text('Privacy Policy', style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline)),
                ),
                Text(' and ', style: TextStyle(fontSize: 16, color: Colors.grey)),
                GestureDetector(
                  onTap: () { print('Terms of Use tapped'); },
                  child: Text('Terms of Use', style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline)),
                ),
                Text('.', style: TextStyle(fontSize: 16, color: Colors.grey)),
              ],
            ),

            SizedBox(height: 24.h), // Adds some space before the end
          ],
        ),
      ),
    );
  }
}
