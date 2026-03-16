import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mypig_farm/app_routes.dart';
import 'package:mypig_farm/controller/home_controller.dart';
import 'package:mypig_farm/controller/roles_controller.dart';
import 'package:mypig_farm/pages/events_page.dart';
import 'package:mypig_farm/pages/history_page.dart';

import 'package:mypig_farm/pages/profile_page.dart';
import 'package:mypig_farm/pages/reports_page.dart';
import 'package:mypig_farm/pages/roles_page.dart';
import 'package:mypig_farm/pages/main_tab_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'My Pig Farm',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Quicksand',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5A954D)),
        scaffoldBackgroundColor: const Color(0xFFDDEBE6),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF5A954D),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      initialBinding: BindingsBuilder(() {
        Get.lazyPut<RolesController>(() => RolesController());
      }),
      initialRoute: AppRoutes.roles,
      getPages: [
        GetPage(name: AppRoutes.roles, page: () => const RolesPage()),
        GetPage(
          name: AppRoutes.home,
          page: () => const MainTabPage(),
          binding: BindingsBuilder(() {
            Get.lazyPut<HomeController>(() => HomeController());
          }),
        ),
        GetPage(name: AppRoutes.events, page: () => const EventsPage()),
        GetPage(name: AppRoutes.reports, page: () => const ReportsPage()),
        GetPage(name: AppRoutes.history, page: () => const HistoryPage()),
        GetPage(name: AppRoutes.profile, page: () => const ProfilePage()),
      ],
    );
  }
}
