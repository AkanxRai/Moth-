import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentPage; // The currently selected index

  const CustomBottomNavBar({super.key, required this.currentPage});

  // Define the route mapping for each index.
  static const Map<int, String> routeMapping = {
    0: '/home',
    1: '/cards',
    2: '/history',
    3: '/profile',
  };

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentPage,
      onTap: (index) {
        // Navigate only if tapping a different item.
        if (index != currentPage) {
          // Replace the current route with the new one.
          Navigator.pushNamedAndRemoveUntil(
            context,
            routeMapping[index]!,
            (route) => false,
          );
        }
      },
      unselectedLabelStyle: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w400,
          color: Color.fromRGBO(140, 140, 140, 1)),
      selectedLabelStyle: TextStyle(
          fontSize: 10, fontWeight: FontWeight.w400, color: Colors.black),
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.black,
      selectedIconTheme: const IconThemeData(color: Colors.black),
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: [
        BottomNavigationBarItem(
          icon: Image.asset(
            currentPage == 0
                ? "assets/icons/home.png"
                : "assets/icons/home-2.png",
            width: 35,
            height: 35,
          ),
          label: 'Home',
        ),
        if (currentPage == 4)
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/wallet-money.png",
              width: 35,
              height: 35,
            ),
            label: 'Wallet',
          ),
        BottomNavigationBarItem(
          icon: Image.asset(
            currentPage == 1
                ? "assets/icons/card_bold.png"
                : "assets/icons/card.png",
            width: 35,
            height: 35,
          ),
          label: 'Cards',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(
            currentPage == 2
                ? "assets/icons/history_bold.png"
                : "assets/icons/history.png",
            width: 35,
            height: 35,
          ),
          label: 'History',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(
            currentPage == 3
                ? "assets/icons/profile_bold.png"
                : "assets/icons/profile.png",
            width: 35,
            height: 35,
          ),
          label: 'Profile',
        ),
      ],
    );
  }
}
