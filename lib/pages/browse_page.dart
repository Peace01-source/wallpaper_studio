// pages/browse_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/category_card.dart';
import '../widgets/category_list_item.dart';
import 'wallpaper_details_page.dart';

class BrowsePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Header ---
          GradientText(
            'Browse Categories',
            style: AppTheme.headingStyle.copyWith(fontSize: 32),
            gradient: AppTheme.primaryGradient,
          ),
          const SizedBox(height: 8),
          Text(
            'Explore our curated collections of stunning wallpapers.',
            style: AppTheme.subheadingStyle,
          ),
          const SizedBox(height: 20),

          // --- View Toggles ---
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: Icon(Icons.grid_view_rounded),
                color: appProvider.isBrowseGridView ? AppTheme.primaryOrange : Colors.grey,
                onPressed: appProvider.isBrowseGridView ? null : () => appProvider.toggleBrowseView(),
              ),
              IconButton(
                icon: Icon(Icons.view_list_rounded),
                color: !appProvider.isBrowseGridView ? AppTheme.primaryOrange : Colors.grey,
                onPressed: !appProvider.isBrowseGridView ? null : () => appProvider.toggleBrowseView(),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // --- Content (Grid or List) ---
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 300),
            firstChild: _buildGridView(context, appProvider), // 3.jpg
            secondChild: _buildListView(context, appProvider), // 4.png
            crossFadeState: appProvider.isBrowseGridView
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
          ),
        ],
      ),
    );
  }

  Widget _buildGridView(BuildContext context, AppProvider appProvider) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 0.75,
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
    );
  }

  Widget _buildListView(BuildContext context, AppProvider appProvider) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: appProvider.categories.length,
      itemBuilder: (context, index) {
        final category = appProvider.categories[index];
        return CategoryListItem(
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
    );
  }
}