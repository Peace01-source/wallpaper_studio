// pages/settings_page.dart
import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _selectedQuality = 'High (Best Quality)';
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(
            'Settings',
            style: AppTheme.headingStyle.copyWith(fontSize: 32),
            gradient: AppTheme.primaryGradient,
          ),
          const SizedBox(height: 8),
          Text(
            'Customize your Wallpaper Studio experience',
            style: AppTheme.subheadingStyle,
          ),
          const SizedBox(height: 40),
          Center(
            child: Card(
              elevation: 2,
              shadowColor: Colors.black12,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.7,
                padding: const EdgeInsets.all(40),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Left Column ---
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Wallpaper Setup", style: AppTheme.headingStyle.copyWith(fontSize: 20)),
                          const SizedBox(height: 30),
                          Text("Image Quality", style: TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 10),
                          DropdownButtonFormField<String>(
                            value: _selectedQuality,
                            items: [
                              'High (Best Quality)',
                              'Medium',
                              'Low',
                            ]
                                .map((q) => DropdownMenuItem(value: q, child: Text(q)))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) setState(() => _selectedQuality = val);
                            },
                            decoration: InputDecoration(
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                          const SizedBox(height: 30),
                          SwitchListTile(
                            title: Text("Notification", style: TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text("Get notified about new wallpapers and updates"),
                            value: _notificationsEnabled,
                            onChanged: (val) => setState(() => _notificationsEnabled = val),
                            activeColor: AppTheme.primaryOrange,
                          ),
                          const SizedBox(height: 40),
                          Row(
                            children: [
                              OutlinedButton(
                                child: Text("Cancel"),
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                                ),
                              ),
                              const SizedBox(width: 10),
                              ElevatedButton(
                                child: Text("Save Settings"),
                                onPressed: () {
                                  // Add save logic
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.primaryOrange,
                                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 40),
                    // --- Right Column ---
                    Expanded(
                      flex: 1,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            // Phone Mockup
                            Icon(Icons.phone_android, size: 200, color: Colors.grey[400]),
                            const SizedBox(height: 20),
                            Chip(
                              label: Text("Connected to device", style: TextStyle(color: Colors.green[800])),
                              backgroundColor: Colors.green[100],
                              avatar: Icon(Icons.check_circle, color: Colors.green[800]),
                            ),
                            const SizedBox(height: 10),
                            TextButton(
                              child: Text("Click to disconnect", style: TextStyle(color: AppTheme.primaryOrange)),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}