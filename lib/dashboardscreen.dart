import 'package:flutter/material.dart';
import 'package:login_template/home_screen.dart';

import 'glassbottom_nav.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const DashboardScreen({super.key, required this.onToggleTheme});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isDark = false;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final List<Widget> _pages = [
      HomeScreen(onToggleTheme: widget.onToggleTheme),
      Center(child: Text("Search Screen")),
      Center(child: Text("Profile Screen")),
    ];

    return Scaffold(
      body: _pages[selectedIndex],
      bottomNavigationBar: GlassBottomNav(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
