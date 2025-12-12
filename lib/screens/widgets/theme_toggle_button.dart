import 'package:flutter/material.dart';
import '../../notifiers/theme_notifier.dart';
import 'package:provider/provider.dart';

/// Tombol toggle tema (gelap/terang) untuk diletakkan di AppBar actions.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, notifier, _) {
        final isDark = notifier.themeMode == ThemeMode.dark;
        return IconButton(
          tooltip: isDark ? 'Ganti ke tema terang' : 'Ganti ke tema gelap',
          icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          onPressed: () {
            notifier.setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
          },
        );
      },
    );
  }
}
