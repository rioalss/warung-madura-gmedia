import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/data/enum/enum_bottom_nav.dart';
import 'package:warung_madura_gmedia/screen/home/presentation/screen/home_screen.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/controllers/main_controller.dart';
import 'package:warung_madura_gmedia/screen/main/presentation/widgets/bottom_nav_widget.dart';
import 'package:warung_madura_gmedia/screen/profile/presentation/screen/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> pages = [
    const HomeScreen(),
    const ProfileScreen(),
  ];
  Widget _buildPage(EnumBottomNavPage page) {
    switch (page) {
      case EnumBottomNavPage.home:
        return const HomeScreen();
      case EnumBottomNavPage.profile:
        return const ProfileScreen();
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: PageView.builder(
        // controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: pages.length,
        onPageChanged: (index) {
          MainController.to.changeTab(EnumBottomNavPage.values[index]);
        },
        itemBuilder: (_, index) {
          return Obx(() {
            return _buildPage(MainController.to.currentPage.value);
          });
        },
      ),
      bottomNavigationBar: Obx(() {
        return const BottomNavWidget();
      }),
    );
  }
}
