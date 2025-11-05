// widgets/wallpaper_setup_modal.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/models.dart';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart'; // <--- TYPO FIXED HERE

class WallpaperSetupModal extends StatefulWidget {
  final Wallpaper wallpaper;
  const WallpaperSetupModal({super.key, required this.wallpaper});

  @override
  _WallpaperSetupModalState createState() => _WallpaperSetupModalState();
}

class _WallpaperSetupModalState extends State<WallpaperSetupModal> {
  String _displayMode = 'Fit';
  bool _autoRotation = true;
  bool _lockWallpaper = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 400,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Wallpaper Setup", style: AppTheme.headingStyle.copyWith(fontSize: 22)),
            Text("Configure your wallpaper settings...", style: AppTheme.subheadingStyle),
            const SizedBox(height: 20),
            // Activated Status
            Row(
              children: [
                Text("Activate Wallpaper", style: TextStyle(fontWeight: FontWeight.w600)),
                const Spacer(),
                Chip(
                  label: Text("Activated", style: TextStyle(color: Colors.green[800])),
                  backgroundColor: Colors.green[100],
                  avatar: Icon(Icons.check_circle, color: Colors.green[800], size: 18),
                ),
              ],
            ),
            const Divider(height: 30),

            // Display Mode
            Text("Display mode", style: TextStyle(fontWeight: FontWeight.w600)),
            RadioListTile<String>(
              title: const Text('Fit'),
              subtitle: const Text('Scale to fit without cropping'),
              value: 'Fit',
              groupValue: _displayMode,
              onChanged: (val) => setState(() => _displayMode = val!),
              activeColor: AppTheme.primaryOrange,
            ),
            RadioListTile<String>(
              title: const Text('Fill'),
              subtitle: const Text('Scale to fill the entire screen'),
              value: 'Fill',
              groupValue: _displayMode,
              onChanged: (val) => setState(() => _displayMode = val!),
              activeColor: AppTheme.primaryOrange,
            ),
            // Add Stretch and Tile if needed

            const Divider(height: 30),

            // Toggles
            SwitchListTile(
              title: Text("Auto-Rotation", style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text("Automatically change at regular intervals"),
              value: _autoRotation,
              onChanged: (val) => setState(() => _autoRotation = val),
              activeColor: AppTheme.primaryOrange,
            ),
            SwitchListTile(
              title: Text("Lock Wallpaper", style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text("Prevent accidental changes"),
              value: _lockWallpaper,
              onChanged: (val) => setState(() => _lockWallpaper = val),
              activeColor: AppTheme.primaryOrange,
            ),
            SwitchListTile(
              title: Text("Sync Across Devices", style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text("Keep wallpaper consistent"),
              value: false,
              onChanged: null, // Disabled
            ),

            const SizedBox(height: 30),
            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  child: Text("Cancel", style: TextStyle(color: Colors.black54)),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  child: Text("Save Settings"),
                  onPressed: () {
                    // 1. Set the wallpaper in the provider
                    Provider.of<AppProvider>(context, listen: false)
                        .setActiveWallpaper(widget.wallpaper);
                    
                    // 2. Close the modal
                    Navigator.pop(context);
                    // 3. Close the details page
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryOrange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}