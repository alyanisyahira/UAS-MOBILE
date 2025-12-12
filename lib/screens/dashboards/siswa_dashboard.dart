// lib/screens/dashboards/siswa_dashboard.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../notifiers/auth_notifier.dart';
import '../auth/login_screen.dart';
import 'tabs/rapor_siswa_tab.dart';
import 'tabs/jadwal_siswa_tab.dart';
import 'tabs/pengumuman_view_tab.dart';
import '../widgets/theme_toggle_button.dart';

class SiswaDashboard extends StatefulWidget {
  const SiswaDashboard({super.key});

  @override
  State<SiswaDashboard> createState() => _SiswaDashboardState();
}

class _SiswaDashboardState extends State<SiswaDashboard> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = [
    const RaporSiswaTab(),
    const JadwalSiswaTab(),
    const PengumumanViewTab(isUserAdmin: false),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void _logout() {
    Provider.of<AuthNotifier>(context, listen: false).logout();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final authNotifier = Provider.of<AuthNotifier>(context);
    final siswaNis = authNotifier.userIdKey;

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [
                    const Color(0xFF0E0F12),
                    const Color(0xFF14171C),
                    const Color(0xFF1C2026),
                  ]
                : [
                    theme.colorScheme.primary.withOpacity(0.25),
                    Colors.white,
                  ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildGlassHeader(context, siswaNis, isDark),
              Expanded(child: _bodyContent()),
              _floatingNavBar(isDark),
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------
  // GLASS HEADER
  // -----------------------
  Widget _buildGlassHeader(BuildContext context, String nis, bool isDark) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.05)
                  : Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Colors.white.withOpacity(isDark ? 0.07 : 0.25),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: cs.primary.withOpacity(0.12),
                  child: Icon(
                    Icons.person,
                    color: cs.primary,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Siswa Dashboard",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                          color: cs.onSurface,
                        ),
                      ),
                      Text(
                        "NIS: $nis",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 12,
                          color: cs.onSurface.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),

                const ThemeToggleButton(),
                IconButton(
                  icon: const Icon(Icons.logout, color: Colors.redAccent),
                  onPressed: _logout,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // -----------------------
  // BODY CONTENT
  // -----------------------
  Widget _bodyContent() {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 360),
      transitionBuilder: (child, anim) =>
          FadeTransition(opacity: anim, child: child),
      child: Padding(
        key: ValueKey<int>(_selectedIndex),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.brightness == Brightness.dark
                ? const Color(0xFF1D2028)
                : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: cs.outline.withOpacity(0.12),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: _widgetOptions[_selectedIndex],
        ),
      ),
    );
  }

  // -----------------------
  // FLOATING NAVBAR
  // -----------------------
  Widget _floatingNavBar(bool isDark) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      child: Container(
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: Colors.white.withOpacity(isDark ? 0.03 : 0.12),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BottomNavigationBar(
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            currentIndex: _selectedIndex,
            selectedItemColor: cs.primary,
            unselectedItemColor:
                isDark ? Colors.white70 : Colors.grey.shade600,
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            onTap: _onItemTapped,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.assignment_outlined),
                activeIcon: Icon(Icons.assignment),
                label: 'Rapor',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.schedule_outlined),
                activeIcon: Icon(Icons.schedule),
                label: 'Jadwal',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.campaign_outlined),
                activeIcon: Icon(Icons.campaign),
                label: 'Pengumuman',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
