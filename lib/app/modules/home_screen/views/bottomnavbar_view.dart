import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/bottom_nav_controller.dart';
import '../../../routes/app_pages.dart';

class BottomnavbarView extends GetView<BottomNavController> {
  const BottomnavbarView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller once
    final BottomNavController controller = Get.put(BottomNavController());

    List<Widget> navItems(int current) => [
      ImageIcon(
        const AssetImage('assets/navigationbar/home.png'),
        size: 24,
        color: current == 0 ? Colors.white : Colors.white,
      ),
      ImageIcon(
        const AssetImage('assets/navigationbar/heart.png'),
        size: 24,
        color: current == 4 ? Colors.white : Colors.white,
      ),

    ImageIcon(
          const AssetImage('assets/navigationbar/add.png'),
          size: 50,
          color: current == 2 ? Colors.white : Colors.white,
        ),

      ImageIcon(
        const AssetImage('assets/navigationbar/message.png'),
        size: 24,
        color: current == 3 ? Colors.white : Colors.white,
      ),
      ImageIcon(
        const AssetImage('assets/navigationbar/person.png'),
        size: 24,
        color: current == 1 ? Colors.white : Colors.white,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        // Use the index to show the corresponding screen
        return controller.screens[controller.index.value];
      }),
      bottomNavigationBar:
      CurvedNavigationBar(
        color: const Color(0xFFEF2A39),
        height: 70,
        index: controller.index.value,
        items: navItems(controller.index.value),
        onTap: controller.changeIndex,
        backgroundColor: Colors.transparent,
        animationDuration: const Duration(milliseconds: 300),
      ),

    );
  }
}
