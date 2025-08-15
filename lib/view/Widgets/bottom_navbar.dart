import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Controller/BottomNavController.dart';
import '../../gen/assets.gen.dart';
import '../../utils/AppColors.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final BottomNavController controller = Get.find();

    return Obx(() {
      return BottomNavigationBar(
        currentIndex: controller.selectedIndex.value,
        onTap: controller.onItemTapped,
        backgroundColor: AppColors.secondary,
        selectedItemColor: AppColors.primaryText,
        unselectedItemColor: AppColors.secondaryText,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              Assets.icons.home.path,
              width: 24,
              height: 24,
              color: AppColors.secondaryText,
            ),
            activeIcon: Image.asset(
              Assets.icons.home.path,
              width: 24,
              height: 24,
              color: AppColors.primary,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              Assets.icons.mark2.path,
              width: 24,
              height: 24,
              color: AppColors.secondaryText,
            ),
            activeIcon: Image.asset(
              Assets.icons.mark1.path,
              width: 24,
              height: 24,
              color: AppColors.primary,
            ),
            label: 'Watchlist',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              Assets.icons.search.path,
              width: 24,
              height: 24,
              color: AppColors.secondaryText,
            ),
            activeIcon: Image.asset(
              Assets.icons.search.path,
              width: 24,
              height: 24,
              color: AppColors.primary,
            ),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              backgroundImage: AssetImage(Assets.icons.account.path),
              radius: 12,
            ),
            activeIcon: CircleAvatar(
              backgroundImage: AssetImage(Assets.icons.account.path),
              radius: 12,
            ),
            label: 'Account',
          ),
        ],
      );
    });
  }
}
