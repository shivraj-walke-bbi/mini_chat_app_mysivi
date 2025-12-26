import 'package:flutter/material.dart';
import 'home_page.dart';
import 'placeholder_page.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [
      HomePage(),
      PlaceholderPage(title: "Offers"),
      PlaceholderPage(title: "Settings"),
    ];

    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: "Home"),
          NavigationDestination(icon: Icon(Icons.local_offer_outlined), label: "Offers"),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: "Settings"),
        ],
      ),
    );
  }
}
