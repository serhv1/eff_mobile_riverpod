import 'package:flutter/material.dart';

class CustomNavigationBar extends StatefulWidget {
  const CustomNavigationBar({super.key});

  @override
  State<CustomNavigationBar> createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
  int currentPageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      onDestinationSelected: (value) {
        setState(() {
          currentPageIndex = value;
        });
      },
      indicatorColor: Colors.amber,
      selectedIndex: currentPageIndex,
      destinations: [
        const NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        const NavigationDestination(
            icon: Icon(Icons.favorite), label: 'Favorites'),
      ],
    );
  }
}
