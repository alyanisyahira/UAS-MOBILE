// lib/main.dart

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart';

// Models
import 'models/user_model.dart';
import 'models/siswa_model.dart';
import 'models/guru_model.dart';
import 'models/jadwal_model.dart'; 
import 'models/nilai_model.dart';
import 'models/pengumuman_model.dart';

// Notifiers
import 'notifiers/siswa_notifier.dart';
import 'notifiers/guru_notifier.dart';
import 'notifiers/jadwal_notifier.dart';
import 'notifiers/nilai_notifier.dart';
import 'notifiers/pengumuman_notifier.dart';
import 'notifiers/auth_notifier.dart';
import 'notifiers/theme_notifier.dart';

// Screens
import 'screens/splash/splash_screen.dart';
 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // Register Hive adapterszz
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(SiswaModelAdapter());
  Hive.registerAdapter(GuruModelAdapter());
  Hive.registerAdapter(JadwalModelAdapter());
  Hive.registerAdapter(NilaiModelAdapter());
  Hive.registerAdapter(PengumumanModelAdapter());

  // Open all boxes
  await Hive.openBox<UserModel>('users');
  await Hive.openBox<SiswaModel>('siswaBox');
  await Hive.openBox<GuruModel>('guruBox');
  await Hive.openBox<JadwalModel>('jadwalBox');
  await Hive.openBox<NilaiModel>('nilaiBox');
  await Hive.openBox<PengumumanModel>('pengumumanBox');
  await Hive.openBox('settings');

  // Insert initial users
  // 4. Buat Data Dummy untuk Login dan Data Master
  final userBox = Hive.box<UserModel>('users');
  await _ensureUserExists(userBox,
      username: 'admin', password: '123', role: 'Admin', idKey: 'ADMIN');
  await _removeExtraAdmins(userBox);

  await _ensureUserExists(userBox,
      username: 'guru01', password: '123', role: 'Guru', idKey: 'G001');
  await _ensureUserExists(userBox,
      username: 'guru02', password: '123', role: 'Guru', idKey: 'G002');
  await _ensureUserExists(userBox,
      username: 'guru03', password: '123', role: 'Guru', idKey: 'G003');
  await _ensureUserExists(userBox,
      username: 'siswa01', password: '123', role: 'Siswa', idKey: 'S001');
  await _ensureUserExists(userBox,
      username: 'siswa02', password: '123', role: 'Siswa', idKey: 'S002');
  await _ensureUserExists(userBox,
      username: 'siswa03', password: '123', role: 'Siswa', idKey: 'S003');
  await _ensureUserExists(userBox,
      username: 'siswa04', password: '123', role: 'Siswa', idKey: 'S004');
  await _ensureUserExists(userBox,
      username: 'siswa05', password: '123', role: 'Siswa', idKey: 'S005');
  await _ensureUserExists(userBox,
      username: 'siswa06', password: '123', role: 'Siswa', idKey: 'S006');
  await _ensureUserExists(userBox,
      username: 'siswa07', password: '123', role: 'Siswa', idKey: 'S007');
  await _ensureUserExists(userBox,
      username: 'siswa08', password: '123', role: 'Siswa', idKey: 'S008');
  await _ensureUserExists(userBox,
      username: 'siswa09', password: '123', role: 'Siswa', idKey: 'S009');
  await _ensureUserExists(userBox,
      username: 'siswa10', password: '123', role: 'Siswa', idKey: 'S010');

  final siswaBox = Hive.box<SiswaModel>('siswaBox');
  _ensureSiswaExists(siswaBox,
      nis: 'S001', nama: 'Budi Santoso', kelas: 'X-IPA', jurusan: 'IPA');
  _ensureSiswaExists(siswaBox,
      nis: 'S002', nama: 'Ani Wijaya', kelas: 'XI-IPS', jurusan: 'IPS');
  _ensureSiswaExists(siswaBox,
      nis: 'S003', nama: 'Andi Pratama', kelas: 'XII-IPA', jurusan: 'IPA');
  _ensureSiswaExists(siswaBox,
      nis: 'S004', nama: 'Citra Lestari', kelas: 'X-IPS', jurusan: 'IPS');
  _ensureSiswaExists(siswaBox,
      nis: 'S005', nama: 'Dewi Laras', kelas: 'XI-IPA', jurusan: 'IPA');
  _ensureSiswaExists(siswaBox,
      nis: 'S006', nama: 'Eka Putra', kelas: 'X-IPA', jurusan: 'IPA');
  _ensureSiswaExists(siswaBox,
      nis: 'S007', nama: 'Fajar Hadi', kelas: 'XI-IPS', jurusan: 'IPS');
  _ensureSiswaExists(siswaBox,
      nis: 'S008', nama: 'Gita Anjani', kelas: 'XII-IPS', jurusan: 'IPS');
  _ensureSiswaExists(siswaBox,
      nis: 'S009', nama: 'Hadi Saputra', kelas: 'XII-IPA', jurusan: 'IPA');
  _ensureSiswaExists(siswaBox,
      nis: 'S010', nama: 'Intan Maharani', kelas: 'XI-IPA', jurusan: 'IPA');

  final guruBox = Hive.box<GuruModel>('guruBox');
  _ensureGuruExists(guruBox,
      nip: 'G001', nama: 'Ibu Rina', mataPelajaran: 'Matematika');
  _ensureGuruExists(guruBox,
      nip: 'G002', nama: 'Bapak Toni', mataPelajaran: 'Bahasa Inggris');
  _ensureGuruExists(guruBox,
      nip: 'G003', nama: 'Ibu Sari', mataPelajaran: 'Fisika');
  _ensureGuruExists(guruBox,
      nip: 'G004', nama: 'Bapak Arman', mataPelajaran: 'Kimia');
  _ensureGuruExists(guruBox,
      nip: 'G005', nama: 'Ibu Lia', mataPelajaran: 'Biologi');

  // Sinkronkan akun login untuk semua guru & siswa yang ada
  for (final guru in guruBox.values) {
    await _ensureUserExists(userBox,
        username: guru.nip, password: '123', role: 'Guru', idKey: guru.nip);
  }
  for (final siswa in siswaBox.values) {
    await _ensureUserExists(userBox,
        username: siswa.nis, password: '123', role: 'Siswa', idKey: siswa.nis);
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthNotifier()),
        ChangeNotifierProvider(create: (_) => SiswaNotifier()),
        ChangeNotifierProvider(create: (_) => GuruNotifier()),
        ChangeNotifierProvider(create: (_) => JadwalNotifier()),
        ChangeNotifierProvider(create: (_) => NilaiNotifier()),
        ChangeNotifierProvider(create: (_) => PengumumanNotifier()),
        ChangeNotifierProvider(create: (_) => ThemeNotifier()),
      ],
      child: const MyApp(),
    ),
  );
}

// =====================================
//               ROOT APP
// =====================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Sistem Informasi Akademik',
          themeMode: themeNotifier.themeMode,
          theme: _lightTheme(),
          darkTheme: _darkTheme(),
          home: const SplashScreen(),
        );
      },
    );
  }
}

ThemeData _lightTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: "Poppins",
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6750A4),
      brightness: Brightness.light,
    ),

    scaffoldBackgroundColor: const Color(0xFFF4F6FA),

    // AppBar Default (jika nanti pakai AppBar biasa)
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black87,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black12,
    ),

    // Card / Glass Material
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
    ),
  );
}


ThemeData _darkTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: "Poppins",

    // Warna utama dark mode
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFBB86FC),
      brightness: Brightness.dark,
    ),

    // Background utama aplikasi
    scaffoldBackgroundColor: const Color(0xFF0D0E12),

    // Default AppBar (untuk screen yang pakai AppBar normal)
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Color(0xFF1A1C21), 
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black26,
    ),

    // Kartu / kontainer untuk dark mode
    cardTheme: CardThemeData(
      color: const Color(0xFF1A1C21),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),

    // Input form styling
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF2A2C32),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
    ),
  );
}


// =====================================
//              HELPERS
// =====================================
Future<void> _ensureUserExists(
  Box<UserModel> box, {
  required String username,
  required String password,
  required String role,
  required String idKey,
}) async {
  UserModel? user = box.values.firstWhereOrNull(
    (u) => u.idKey == idKey || u.username == username,
  );

  if (user == null) {
    await box.add(UserModel(
      username: username,
      password: password,
      role: role,
      idKey: idKey,
    ));
  }
}

Future<void> _removeExtraAdmins(Box<UserModel> box) async {
  final keysToRemove = box.keys.where((key) {
    final user = box.get(key);
    return user != null && user.role == "Admin" && user.idKey != "ADMIN";
  }).toList();

  if (keysToRemove.isNotEmpty) {
    await box.deleteAll(keysToRemove);
  }
}

void _ensureSiswaExists(
  Box<SiswaModel> box, {
  required String nis,
  required String nama,
  required String kelas,
  required String jurusan,
}) {
  final exists = box.values.any((s) => s.nis == nis);
  if (!exists) {
    box.add(
      SiswaModel(
        nis: nis,
        nama: nama,
        kelas: kelas,
        jurusan: jurusan,
      ),
    );
  }
}

void _ensureGuruExists(
  Box<GuruModel> box, {
  required String nip,
  required String nama,
  required String mataPelajaran,
}) {
  final exists = box.values.any((g) => g.nip == nip);
  if (!exists) {
    box.add(
      GuruModel(
        nip: nip,
        nama: nama,
        mataPelajaran: mataPelajaran,
      ),
    );
  }
}

