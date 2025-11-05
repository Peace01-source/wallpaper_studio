// pages/wallpaper_details_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/models.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/wallpaper_setup_modal.dart';
import '../widgets/wallpaper_thumbnail.dart';

class WallpaperDetailsPage extends StatefulWidget {
  final Category category;
  const WallpaperDetailsPage({super.key, required this.category});

  @override
  _WallpaperDetailsPageState createState() => _WallpaperDetailsPageState();
}

class _WallpaperDetailsPageState extends State<WallpaperDetailsPage> {
  @override
  void initState() {
    super.initState();
    // Select the first wallpaper for preview by default
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppProvider>(context, listen: false)
          .selectPreview(widget.category.wallpapers.first);
    });
  }

  @override
  Widget build(BuildContext context) {
    // This Consumer rebuilds only the right column when the preview changes
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        final selectedWp = appProvider.selectedPreviewWallpaper ?? widget.category.wallpapers.first;

        return Scaffold(
          backgroundColor: Colors.white,
          body: Row(
            children: [
              // --- Left Column (Grid) ---
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextButton.icon(
                        icon: const Icon(Icons.arrow_back, color: Colors.black54),
                        label: const Text("Back to Categories", style: TextStyle(color: Colors.black54)),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(height: 20),
                      Text(widget.category.title, style: AppTheme.headingStyle.copyWith(fontSize: 28)),
                      // In a real app, you'd implement this toggle
                      // Row(children: [Icon(Icons.grid_view), Icon(Icons.list)]),
                      const SizedBox(height: 20),
                      Expanded(
                        child: GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            childAspectRatio: 0.7,
                          ),
                          itemCount: widget.category.wallpapers.length,
                          itemBuilder: (context, index) {
                            final wallpaper = widget.category.wallpapers[index];
                            return WallpaperThumbnail(
                              wallpaper: wallpaper,
                              isSelected: wallpaper.id == selectedWp.id,
                              isFavorite: appProvider.isFavorite(wallpaper),
                              onTap: () => appProvider.selectPreview(wallpaper),
                              onFavoriteToggle: () => appProvider.toggleFavorite(wallpaper),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // --- Right Column (Preview) ---
              Expanded(
                flex: 1,
                child: Container(
                  color: const Color(0xFFF8F9FA),
                  padding: const EdgeInsets.all(30.0),
                  child: Column( // This is the main column for the right side
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // This Expanded + SingleChildScrollView is the FIX
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Preview", style: AppTheme.headingStyle.copyWith(fontSize: 22)),
                              const SizedBox(height: 30),
                              // Phone Mockup
                              Container(
                                height: 400,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey[300]!, width: 8),
                                  borderRadius: BorderRadius.circular(24),
                                  color: Colors.black,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.asset(selectedWp.imagePath, fit: BoxFit.cover),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(selectedWp.name, style: AppTheme.headingStyle.copyWith(fontSize: 20)),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8.0,
                                children: selectedWp.tags
                                    .map((tag) => Chip(
                                          label: Text(tag),
                                          backgroundColor: Colors.grey[200],
                                        ))
                                    .toList(),
                              ),
                              const SizedBox(height: 10),
                              Text(selectedWp.description, style: AppTheme.subheadingStyle),
                              const SizedBox(height: 20), // Add spacing at the bottom
                            ],
                          ),
                        ),
                      ),
                      
                      // --- Action Buttons (now fixed at the bottom) ---
                      Row(
                        children: [
                          OutlinedButton.icon(
                            icon: Icon(
                              appProvider.isFavorite(selectedWp) ? Icons.favorite : Icons.favorite_border,
                              color: appProvider.isFavorite(selectedWp) ? Colors.red : Colors.black54,
                            ),
                            label: const Text("Save to Favourites"),
                            onPressed: () => appProvider.toggleFavorite(selectedWp),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.black54,
                              minimumSize: const Size(0, 45),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              child: const Text("Set to Wallpaper"),
                              onPressed: () {
                                // Show the Modal (6.jpg)
                                showDialog(
                                  context: context,
                                  barrierDismissible: true,
                                  builder: (_) => WallpaperSetupModal(wallpaper: selectedWp),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.primaryOrange,
                                minimumSize: const Size(0, 45),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}