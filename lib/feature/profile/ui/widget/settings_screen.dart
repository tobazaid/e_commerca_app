import 'package:flutter/material.dart';
import 'package:e_commerce_app/core/utils/app_color.dart';

class SettingsScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.withOpacity(0.3),
            ),
          ),
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: Icon(
              isDarkMode
                  ? Icons.dark_mode
                  : Icons.light_mode,
              color: AppColor.mainColor,
            ),
            title: const Text(
              'Dark Mode',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              isDarkMode
                  ? 'Dark Mode is ON'
                  : 'Light Mode is ON',
            ),
            value: isDarkMode,
            onChanged: onThemeChanged,
          ),
        ),
      ),
    );
  }
}