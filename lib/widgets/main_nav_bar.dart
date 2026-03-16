import 'package:flutter/material.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';

class MainNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const MainNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ConvexAppBar(
      style: TabStyle.react,
      backgroundColor: const Color(0xFF5A954D),
      color: const Color(0xFFB3CCA8),
      activeColor: Colors.white,
      top: -24,
      curveSize: 90,
      height: 60,
      items: [
        TabItem(
          icon: const Icon(Icons.home, color: Color(0xFFB3CCA8)),
          activeIcon: OverflowBox(
            maxWidth: double.infinity,
            maxHeight: double.infinity,
            child: Transform.translate(
              offset: const Offset(0, 0),
              child: Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.home,
                  color: Color(0xFF5A954D),
                  size: 32,
                ),
              ),
            ),
          ),
          title: currentIndex == 0 ? '' : 'Home',
        ),
        TabItem(
          icon: const Icon(Icons.warehouse_outlined, color: Color(0xFFB3CCA8)),
          activeIcon: OverflowBox(
            maxWidth: double.infinity,
            maxHeight: double.infinity,
            child: Transform.translate(
              offset: const Offset(0, 0),
              child: Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.warehouse_outlined,
                  color: Color(0xFF5A954D),
                  size: 32,
                ),
              ),
            ),
          ),
          title: currentIndex == 1 ? '' : 'Events',
        ),
        TabItem(
          icon: const Icon(Icons.assignment, color: Color(0xFFB3CCA8)),
          activeIcon: OverflowBox(
            maxWidth: double.infinity,
            maxHeight: double.infinity,
            child: Transform.translate(
              offset: const Offset(0, 0),
              child: Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.assignment,
                  color: Color(0xFF5A954D),
                  size: 32,
                ),
              ),
            ),
          ),
          title: currentIndex == 2 ? '' : 'Reports',
        ),
        TabItem(
          icon: const Icon(Icons.history_outlined, color: Color(0xFFB3CCA8)),
          activeIcon: OverflowBox(
            maxWidth: double.infinity,
            maxHeight: double.infinity,
            child: Transform.translate(
              offset: const Offset(0, 0),
              child: Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.history_outlined,
                  color: Color(0xFF5A954D),
                  size: 32,
                ),
              ),
            ),
          ),
          title: currentIndex == 3 ? '' : 'History',
        ),
        TabItem(
          icon: const Icon(Icons.person_outline, color: Color(0xFFB3CCA8)),
          activeIcon: OverflowBox(
            maxWidth: double.infinity,
            maxHeight: double.infinity,
            child: Transform.translate(
              offset: const Offset(0, 0),
              child: Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_outline,
                  color: Color(0xFF5A954D),
                  size: 32,
                ),
              ),
            ),
          ),
          title: currentIndex == 4 ? '' : 'Profile',
        ),
      ],
      initialActiveIndex: currentIndex,
      onTap: onTap,
    );
  }
}
