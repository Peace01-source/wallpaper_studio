// providers/app_provider.dart
import 'package:flutter/material.dart';
import '../data/models.dart';
import '../pages/browse_page.dart';
import '../pages/favorites_page.dart';
import '../pages/home_page.dart';
import '../pages/settings_page.dart';

class AppProvider extends ChangeNotifier {
  // --- App State ---
  int _selectedIndex = 0;
  int? _hoveredIndex;
  bool _isBrowseGridView = true;
  Wallpaper? _activeWallpaper;
  List<Wallpaper> _favorites = [];
  Wallpaper? _selectedPreviewWallpaper;

  // --- Data ---
  // In a real app, this would be fetched from an API
  final List<Category> _categories = DummyData.getCategories();
  List<Category> get categories => _categories;

  // --- Getters ---
  int get selectedIndex => _selectedIndex;
  int? get hoveredIndex => _hoveredIndex;
  bool get isBrowseGridView => _isBrowseGridView;
  Wallpaper? get activeWallpaper => _activeWallpaper;
  List<Wallpaper> get favorites => _favorites;
  Wallpaper? get selectedPreviewWallpaper => _selectedPreviewWallpaper;

  // --- Pages (for IndexedStack) ---
  final List<Widget> _pages = [
    HomePage(),
    BrowsePage(),
    FavoritesPage(),
    SettingsPage(),
  ];
  List<Widget> get pages => _pages;

  // --- Methods ---
  void selectPage(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setHover(int? index) {
    _hoveredIndex = index;
    notifyListeners();
  }

  void toggleBrowseView() {
    _isBrowseGridView = !_isBrowseGridView;
    notifyListeners();
  }

  void selectPreview(Wallpaper wallpaper) {
    _selectedPreviewWallpaper = wallpaper;
    notifyListeners();
  }

  void setActiveWallpaper(Wallpaper wallpaper) {
    _activeWallpaper = wallpaper;
    // Optionally navigate home when a wallpaper is set
    _selectedIndex = 0;
    notifyListeners();
  }

  void toggleFavorite(Wallpaper wallpaper) {
    if (_favorites.contains(wallpaper)) {
      _favorites.remove(wallpaper);
    } else {
      _favorites.add(wallpaper);
    }
    notifyListeners();
  }

  bool isFavorite(Wallpaper wallpaper) {
    return _favorites.contains(wallpaper);
  }
}