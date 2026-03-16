import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mypig_farm/controller/home_controller.dart';
import 'package:mypig_farm/pages/home_page.dart';
import 'package:mypig_farm/pages/events_page.dart';
import 'package:mypig_farm/pages/reports_page.dart';
import 'package:mypig_farm/pages/history_page.dart';
import 'package:mypig_farm/pages/profile_page.dart';
import '../widgets/main_nav_bar.dart';

class MainTabPage extends GetView<HomeController> {
  const MainTabPage({super.key});

  static final List<Widget> _pages = [
    HomePage(),
    EventsPage(),
    ReportsPage(),
    HistoryPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: _pages[controller.activeTabIndex.value],
        bottomNavigationBar: MainNavBar(
          currentIndex: controller.activeTabIndex.value,
          onTap: controller.setActiveTab,
        ),
      ),
    );
  }
}
