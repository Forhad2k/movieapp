import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movieapp/utils/AppColors.dart';
import '../../Controller/SubcriptionController.dart';
import '../Custom Widgets/CustomButton.dart';
import '../Custom Widgets/CustomPlanCard.dart';
import 'SubcriptionFeature.dart';

class SubscriptionBottomSheet extends StatelessWidget {
  final SubscriptionController controller = Get.put(SubscriptionController());


  @override
  Widget build(BuildContext context) {
    return Container(

      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        color: Colors.black,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Header
          Text(
            'Subscribe to Premium Plan',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Get the premium plan and get unlimited access content for watching movies.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 16),

          // Subscription Plans
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => controller.selectPlan("Annually"),
                child: Obx(() => PlanCard(
                  title: 'Annually',
                  price: '\$79.99 / year',
                  subtitle: 'Billed annually with 14-day trial',
                  isSelected: controller.selectedPlan.value == "Annually",
                )),
              ),
              GestureDetector(
                onTap: () => controller.selectPlan("Monthly"),
                child: Obx(() => PlanCard(
                  title: 'Monthly',
                  price: '\$7.99 / month',
                  subtitle: 'Billed monthly',
                  isSelected: controller.selectedPlan.value == "Monthly",
                )),
              ),
            ],
          ),
          SizedBox(height: 24),

          // Features List
          FeatureItem(
            icon: "assets/icons/Play.png",
            title: 'Unlimited Content',
            description: 'Watching unlimited content in one app',
          ),
          SizedBox(height: 12),
          FeatureItem(
            icon: "assets/icons/3 User.png",
            title: 'Sharing Accounts',
            description: 'Enjoy access with your beloved friends or family',
          ),
          SizedBox(height: 12),
          FeatureItem(
            icon: "assets/icons/Star1.png",
            title: 'FHD Quality',
            description: 'The best service for you with best quality player',
          ),
          SizedBox(height: 250),

          // Action Button
          CustomElevatedButton(
            text: 'Start your 14-days trial',
            onPressed: () {
              controller.subscribe();
              Get.back();
            },
            backgroundColor: AppColors.primary,
            textColor: AppColors.primaryText,
          )
        ],
      ),
    );
  }
}





