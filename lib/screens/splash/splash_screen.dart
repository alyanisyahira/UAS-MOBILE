import 'package:flutter/material.dart';
import '../auth/login_screen.dart';
import '../../../screens/landing/landing_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initApp();
  }

  Future<void> _initApp() async {
    // Di sini kamu bisa load data awal, cek auth, dsb.
    // Untuk sementara delay 2 detik:
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Setelah selesai, masuk ke dashboard utama
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const LandingPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient konsisten dengan tab lain
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  isDark
                      ? const Color(0xFF0E0F18)
                      : const Color(0xFFF4F6FA),
                  isDark
                      ? const Color(0xFF171827)
                      : const Color(0xFFFFFFFF),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Konten tengah
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo / icon utama
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.school_rounded,
                    size: 56,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Sistem Akademik Sekolah',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Mengelola data akademik dengan mudah',
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? Colors.white70 : Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 26,
                  height: 26,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation(
                      theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
