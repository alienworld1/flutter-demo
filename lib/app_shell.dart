import 'package:flutter/material.dart';

import 'pages/counter_page.dart';
import 'pages/greeting_card_page.dart';
import 'pages/playground_page.dart';
import 'pages/profile_page.dart';
import 'pages/simple_form_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  static const _titles = [
    'Profile',
    'Greeting Card',
    'Counter',
    'Simple Form',
    'Playground',
  ];

  static const _pages = [
    ProfilePage(),
    GreetingCardPage(),
    CounterPage(),
    SimpleFormPage(),
    PlaygroundPage(),
  ];

  void _setIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(_titles[_currentIndex]),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _setIndex,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          NavigationDestination(
            icon: Icon(Icons.card_giftcard_outlined),
            selectedIcon: Icon(Icons.card_giftcard),
            label: 'Card',
          ),
          NavigationDestination(
            icon: Icon(Icons.exposure_plus_1_outlined),
            selectedIcon: Icon(Icons.exposure_plus_1),
            label: 'Counter',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Form',
          ),
          NavigationDestination(
            icon: Icon(Icons.code_outlined),
            selectedIcon: Icon(Icons.code),
            label: 'Playground',
          ),
        ],
      ),
    );
  }
}
