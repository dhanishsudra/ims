import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ims/modules/categories/category_screen.dart';
import 'package:ims/modules/home/home_screen.dart';
import 'package:ims/modules/items/item_screen.dart';
import 'package:ims/modules/navigation/navigation_controller.dart';
import 'package:ims/modules/settings/setting_screen.dart';
import 'package:ims/modules/navigation/bottom_nav.dart';

class MainNavigationScreen extends GetView<NavigationController> {
   const MainNavigationScreen({super.key});

final List<Widget> screens = const [
  HomeScreen(),
  ItemScreen(),
  CategoryScreen(),
  SettingScreen(),
];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
       body: IndexedStack(
         index: controller.currentIndex.value,
         children: screens,
       ),
          bottomNavigationBar: BottomNav(
          currentIndex: controller.currentIndex.value,
          onTap: (index) => controller.changeIndex(index),
      ),
      ),
    );
  }
}
