// pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/category_card.dart';
import '../pages/wallpaper_details_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    final activeWallpaper = appProvider.activeWallpaper;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (activeWallpaper != null) ...[
            // --- Active Wallpaper Card (2.jpg) ---
            Text(
              "Your Active Wallpaper",
              style: AppTheme.headingStyle.copyWith(fontSize: 24),
            ),
            const SizedBox(height: 20),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              shadowColor: Colors.black12,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        activeWallpaper.imagePath,
                        width: 150,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activeWallpaper.name,
                            style: AppTheme.headingStyle.copyWith(fontSize: 20, color: Colors.black87),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "This wallpaper is currently set as your active background",
                            style: AppTheme.subheadingStyle,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Category: ${activeWallpaper.category} | Selection: ${activeWallpaper.name}",
                            style: AppTheme.subheadingStyle.copyWith(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    IconButton(onPressed: () {}, icon: Icon(Icons.share, color: Colors.black54)),
                    IconButton(onPressed: () {}, icon: Icon(Icons.settings, color: Colors.black54)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
          ] else ...[
            // --- Default Homepage (1.jpg) ---
            GradientText(
              'Discover Beautiful Wallpapers',
              style: AppTheme.headingStyle.copyWith(fontSize: 32),
              gradient: AppTheme.primaryGradient,
            ),
            const SizedBox(height: 8),
            Text(
              'Discover curated collections of stunning wallpapers. Browse by category, preview in full-screen, and set your favorites.',
              style: AppTheme.subheadingStyle,
            ),
            const SizedBox(height: 40),
          ],

          // --- Categories Section (Common to both) ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Categories",
                style: AppTheme.headingStyle.copyWith(fontSize: 24),
              ),
              TextButton(
                onPressed: () => Provider.of<AppProvider>(context, listen: false).selectPage(1),
                child: Text(
                  "See All",
                  style: TextStyle(color: AppTheme.primaryOrange),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 0.75, // Adjust this ratio
            ),
            itemCount: appProvider.categories.length,
            itemBuilder: (context, index) {
              final category = appProvider.categories[index];
              return CategoryCard(
                category: category,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => WallpaperDetailsPage(category: category),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}