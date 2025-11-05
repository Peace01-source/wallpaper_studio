// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';
import 'utils/app_theme.dart';
import 'widgets/nav_item.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen to provider to rebuild on theme/font changes if you add them
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wallpaper Studio',
      theme: AppTheme.lightTheme,
      home: const MainShell(),
    );
  }
}

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wallpaper Studio'),
        actions: [
          NavItem(
            icon: Icons.home,
            label: 'Home',
            index: 0,
            selectedIndex: appProvider.selectedIndex,
            hoveredIndex: appProvider.hoveredIndex,
            onTap: () => appProvider.selectPage(0),
            onHover: appProvider.setHover,
          ),
          NavItem(
            icon: Icons.explore,
            label: 'Browse',
            index: 1,
            selectedIndex: appProvider.selectedIndex,
            hoveredIndex: appProvider.hoveredIndex,
            onTap: () => appProvider.selectPage(1),
            onHover: appProvider.setHover,
          ),
          NavItem(
            icon: Icons.favorite,
            label: 'Favourites',
            index: 2,
            selectedIndex: appProvider.selectedIndex,
            hoveredIndex: appProvider.hoveredIndex,
            onTap: () => appProvider.selectPage(2),
            onHover: appProvider.setHover,
          ),
          NavItem(
            icon: Icons.settings,
            label: 'Settings',
            index: 3,
            selectedIndex: appProvider.selectedIndex,
            hoveredIndex: appProvider.hoveredIndex,
            onTap: () => appProvider.selectPage(3),
            onHover: appProvider.setHover,
          ),
          const SizedBox(width: 24),
        ],
      ),
      // Body switches based on the selected index from the provider
      body: IndexedStack(
        index: appProvider.selectedIndex,
        children: appProvider.pages,
      ),
    );
  }
}