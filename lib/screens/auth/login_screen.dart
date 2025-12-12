// lib/screens/auth/login_screen.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../notifiers/auth_notifier.dart';
import '../dashboards/admin_dashboard.dart';
import '../dashboards/guru_dashboard.dart';
import '../dashboards/siswa_dashboard.dart';
import '../landing/landing_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _errorMessage;

  void _login() {
    final auth = Provider.of<AuthNotifier>(context, listen: false);
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    auth.login(username, password);

    if (auth.isAuthenticated) {
      final role = auth.currentUser!.role;

      Widget dashboard = switch (role) {
        'Admin' => const AdminDashboard(),
        'Guru'  => const GuruDashboard(),
        'Siswa' => const SiswaDashboard(),
        _       => const SizedBox(),
      };

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => dashboard),
      );
    } else {
      setState(() => _errorMessage = "Username atau password salah!");
    }
  }

  void _backToLanding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LandingPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? const [
                  Color(0xFF0E0F12),
                  Color(0xFF14171C),
                  Color(0xFF1C2026),
                ]
              : [
                  cs.primary.withOpacity(0.25),
                  Colors.white,
                ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Baris back + title
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        color: cs.onSurface,
                        onPressed: _backToLanding,
                      ),
                      const SizedBox(width: 4),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Sistem Akademik Sekolah",
                            style: TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black.withOpacity(1),
                            ),
                          ),
                          Text(
                            "Masuk ke akun Anda",
                            style: TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 11,
                              color: Colors.black.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Card login glass
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                      child: Container(
                        padding:
                            const EdgeInsets.fromLTRB(22, 22, 22, 24),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withOpacity(0.06)
                              : Colors.white.withOpacity(0.95),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color:
                                Colors.white.withOpacity(isDark ? 0.18 : 0.5),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.18),
                              blurRadius: 25,
                              offset: const Offset(0, 14),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Login",
                              style: TextStyle(
                                fontFamily: "Poppins",
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Masukkan username dan password yang sudah diberikan sekolah.",
                              style: TextStyle(
                                fontFamily: "Poppins",
                                fontSize: 11.5,
                                color: cs.onSurface.withOpacity(0.7),
                              ),
                            ),
                            const SizedBox(height: 22),
                            _buildInput(
                              controller: _usernameController,
                              icon: Icons.person_outline,
                              label: "Username / NIP / NIS",
                            ),
                            const SizedBox(height: 14),
                            _buildInput(
                              controller: _passwordController,
                              icon: Icons.lock_outline,
                              label: "Password",
                              obscure: true,
                            ),
                            if (_errorMessage != null) ...[
                              const SizedBox(height: 10),
                              Text(
                                _errorMessage!,
                                style: const TextStyle(
                                  color: Colors.redAccent,
                                  fontFamily: "Poppins",
                                  fontSize: 12,
                                ),
                              ),
                            ],
                            const SizedBox(height: 22),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _login,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: cs.primary,
                                  foregroundColor: cs.onPrimary,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  "Masuk",
                                  style: TextStyle(
                                    fontFamily: "Poppins",
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    "Gunakan akun percobaan:\n"
                    "Admin: admin / 123   •   Guru: G001 / 123   •   Siswa: S001–S010 / 123",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 11,
                      height: 1.5,
                      color: cs.onSurface.withOpacity(0.75),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required IconData icon,
    required String label,
    bool obscure = false,
  }) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return TextField(
      controller: controller,
      obscureText: obscure,
      style: TextStyle(
        fontFamily: "Poppins",
        color: cs.onSurface,
        fontSize: 13,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          fontFamily: "Poppins",
          fontSize: 12,
          color: cs.onSurface.withOpacity(0.8),
        ),
        prefixIcon: Icon(
          icon,
          color: cs.primary,
        ),
        filled: true,
        fillColor: cs.surface.withOpacity(0.08),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: cs.onSurface.withOpacity(0.15),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: cs.primary,
            width: 1.3,
          ),
        ),
      ),
    );
  }
}
