import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Import GetX
import 'package:movieapp/utils/AppColors.dart';
import '../../gen/assets.gen.dart'; // Import the generated assets from flutter_gen

class CustomTextField extends StatelessWidget {
  final AssetGenImage icon; // AssetGenImage for flutter_gen icons
  final String hintText;
  final bool obscureText;
  final TextEditingController controller;
  final RxBool isFocused = false.obs; // Reactive variable to track focus state
  final FocusNode focusNode = FocusNode(); // FocusNode created outside the build method

  CustomTextField({
    required this.icon,
    required this.hintText,
    required this.obscureText,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    // Attach a listener to the focusNode
    focusNode.addListener(() {
      isFocused.value = focusNode.hasFocus; // Update the focus state
    });

    return Container(
      height: 48, // Set the height of the text field container
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        focusNode: focusNode, // Attach the FocusNode
        decoration: InputDecoration(
          prefixIcon: Padding(
            padding: EdgeInsets.all(12.0), // Add space around the icon
            child: Obx(() {
              return ImageIcon(
                icon.provider(),
                color: isFocused.value ? Colors.blue : Colors.grey,
                size: 20,
              );
            }),
          ),
          hintText: hintText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: BorderSide(color: AppColors.primaryText.withOpacity(0.24)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: BorderSide(color: Color(0xff0081FA)),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 12.0), // Adjust the vertical padding to center the text vertically
        ),
        style: TextStyle(color: AppColors.primaryText),
      ),
    );
  }
}
