// pages/favorites_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/wallpaper_thumbnail.dart';
import 'wallpaper_details_page.dart';

class FavoritesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(
            'Saved Wallpapers',
            style: AppTheme.headingStyle.copyWith(fontSize: 32),
            gradient: AppTheme.primaryGradient,
          ),
          const SizedBox(height: 8),
          Text(
            'Your saved wallpapers collection',
            style: AppTheme.subheadingStyle,
          ),
          const SizedBox(height: 40),
          appProvider.favorites.isEmpty
              ? _buildEmptyState(context, appProvider) // 8.png
              : _buildPopulatedState(appProvider), // 7.jpg
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppProvider appProvider) {
    return Center(
      heightFactor: 2, // Push to center
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.layers_clear, size: 100, color: Colors.grey[300]),
          const SizedBox(height: 20),
          Text("No Saved Wallpapers", style: AppTheme.headingStyle.copyWith(fontSize: 22)),
          const SizedBox(height: 10),
          Text(
            "Start saving your favorite wallpapers to see them here",
            style: AppTheme.subheadingStyle,
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            child: const Text("Browse Wallpapers"),
            onPressed: () => appProvider.selectPage(1), // Go to Browse
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryOrange,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopulatedState(AppProvider appProvider) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, // More items, maybe 4-col
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.7,
      ),
      itemCount: appProvider.favorites.length,
      itemBuilder: (context, index) {
        final wallpaper = appProvider.favorites[index];
        final category = appProvider.categories.firstWhere((c) => c.title == wallpaper.category);
        return WallpaperThumbnail(
          wallpaper: wallpaper,
          isSelected: false,
          isFavorite: true,
          onTap: () {
            // Navigate to details page when clicking a favorite
             Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WallpaperDetailsPage(category: category),
                ),
              ).then((_) => appProvider.selectPreview(wallpaper)); // Reselect
          },
          onFavoriteToggle: () => appProvider.toggleFavorite(wallpaper),
        );
      },
    );
  }
}