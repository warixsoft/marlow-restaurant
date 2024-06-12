import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:marlow/theme.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        backgroundColor: cream,
        indicatorColor: wine.withOpacity(0.12),
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: navigationShell.goBranch,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.nights_stay_outlined), label: 'Tonight'),
          NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Menu'),
          NavigationDestination(icon: Icon(Icons.event_seat_outlined), label: 'Book'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Order'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'You'),
        ],
      ),
    );
  }
}
