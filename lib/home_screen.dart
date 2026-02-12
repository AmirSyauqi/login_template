import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';

import 'widget/quick_action_default.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const HomeScreen({super.key, required this.onToggleTheme});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<QuickActionItem> quickActions = [
    const QuickActionItem(
      title: 'Explore',
      icon: Amicons.iconly_discovery_fill,
    ),
    QuickActionItem(
      title: 'Favorites',
      icon: Amicons.iconly_heart_fill,
      onTap: () => debugPrint('Favorites tapped'),
    ),
    const QuickActionItem(title: 'History', icon: Amicons.iconly_document_fill),
    const QuickActionItem(title: 'Share', icon: Amicons.iconly_send_fill),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick Actions - Filled
            _sectionTitle(context, 'Quick Actions (Filled)'),
            const SizedBox(height: 12),
            QuickActionDefault(
              actions: quickActions,
              variant: QuickActionsVariant.filled,
            ),
            const SizedBox(height: 16),

            // Quick Actions - Outlined
            _sectionTitle(context, 'Quick Actions (Outlined)'),
            const SizedBox(height: 12),
            QuickActionDefault(
              actions: quickActions,
              variant: QuickActionsVariant.outlined,
              backgroundColor: Colors.white,
            ),
            const SizedBox(height: 16),

            // Quick Actions - Glass
            _sectionTitle(context, 'Quick Actions (Glass)'),
            const SizedBox(height: 12),
            QuickActionDefault(
              actions: quickActions,
              variant: QuickActionsVariant.glass,
            ),
            const SizedBox(height: 16),
            //Quick Actions - Default
            _sectionTitle(context, 'Quick Actions (Custom - Outlined)'),
            const SizedBox(height: 12),
            QuickActionDefault(
              actions: quickActions,
              variant: QuickActionsVariant.outlined,
              outlineColor: Colors.deepOrange,
              textColor: Colors.deepOrange,
              iconColor: Colors.deepOrange,
            ),
            const SizedBox(height: 16),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Padding _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      centerTitle: true,
      title: const Text('HOME'),
      actions: [_toggleThemeButton()],
    );
  }

  IconButton _toggleThemeButton() {
    return IconButton(
      padding: const EdgeInsets.only(right: 16),
      onPressed: widget.onToggleTheme,
      icon: const Icon(Icons.brightness_6),
    );
  }
}
