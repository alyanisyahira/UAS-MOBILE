import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../notifiers/auth_notifier.dart';
import '../../../notifiers/jadwal_notifier.dart';
import '../../../notifiers/siswa_notifier.dart';

class JadwalSiswaTab extends StatelessWidget {
  const JadwalSiswaTab({super.key});

  @override
  Widget build(BuildContext context) {
    final authNotifier = Provider.of<AuthNotifier>(context);
    final jadwalNotifier = Provider.of<JadwalNotifier>(context);
    final siswaNotifier = Provider.of<SiswaNotifier>(context);

    final siswaNis = authNotifier.userIdKey;
    final siswa = siswaNotifier.getSiswaByNis(siswaNis);

    if (siswa == null) {
      return const Center(child: Text('Data Siswa tidak ditemukan.'));
    }

    final siswaKelas = siswa.kelas;

    // Filter jadwal berdasarkan kelas siswa
    final jadwalKelas = jadwalNotifier.listJadwal
        .where((j) => j.kelas.toLowerCase() == siswaKelas.toLowerCase())
        .toList();

    // Mengelompokkan jadwal berdasarkan hari
    final Map<String, List> jadwalPerHari = {};
    for (var jadwal in jadwalKelas) {
      jadwalPerHari.putIfAbsent(jadwal.hari, () => []);
      jadwalPerHari[jadwal.hari]!.add(jadwal);
    }

    final List<String> hariSorted = jadwalPerHari.keys.toList()
      ..sort((a, b) => _getHariIndex(a).compareTo(_getHariIndex(b)));

    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Stack(
      children: [
        // Background gradient konsisten
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                isDark
                    ? const Color.fromARGB(0, 14, 15, 18)
                    : const Color.fromARGB(0, 244, 246, 250),
                isDark
                    ? const Color.fromARGB(0, 23, 24, 39)
                    : const Color.fromARGB(0, 255, 255, 255),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),

        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(72),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withOpacity(0.06) : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? Colors.black.withOpacity(0.03)
                            : Colors.black.withOpacity(0.39),
                        blurRadius: 18,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      'Jadwal Kelas $siswaKelas',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: jadwalKelas.isEmpty
                ? Center(
                    child: Text(
                      'Belum ada jadwal pelajaran untuk kelas $siswaKelas.',
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: hariSorted.length,
                    itemBuilder: (context, index) {
                      final hari = hariSorted[index];
                      final list = jadwalPerHari[hari] as List<dynamic>;

                      // Urutkan berdasarkan jam mulai
                      list.sort((a, b) => a.jamMulai.compareTo(b.jamMulai));

                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF141522)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withOpacity(0.6)
                                : const Color.fromARGB(195, 33, 32, 32)
                                    .withOpacity(0.6),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: isDark
                                  ? const Color.fromARGB(114, 0, 0, 0)
                                      .withOpacity(0.03)
                                  : const Color.fromARGB(114, 0, 0, 0)
                                      .withOpacity(0.39),
                              blurRadius: 18,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Theme(
                          data:
                              theme.copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            tilePadding: const EdgeInsets.symmetric(
                                horizontal: 22, vertical: 16),
                            childrenPadding: const EdgeInsets.fromLTRB(
                                22, 0, 22, 14),
                            title: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: cs.primary.withOpacity(0.15),
                                  ),
                                  child: Icon(
                                    Icons.calendar_today_rounded,
                                    size: 20,
                                    color: cs.primary,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'Hari $hari',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: cs.primary.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '${list.length} Mapel',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: cs.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            children: list.map((jadwal) {
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: isDark
                                      ? Colors.white.withOpacity(0.06)
                                      : const Color(0xFFF7F7F7),
                                  border: Border.all(
                                    color: cs.outline.withOpacity(0.08),
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: cs.primary.withOpacity(0.18),
                                      ),
                                      child: const Icon(
                                        Icons.schedule_rounded,
                                        color: Colors.blue,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            jadwal.mataPelajaran,
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
                                              color: isDark
                                                  ? Colors.white
                                                  : Colors.black87,
                                            ),
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            'Jam: ${jadwal.jamMulai} - ${jadwal.jamSelesai}',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: isDark
                                                  ? Colors.white70
                                                  : Colors.grey[800],
                                            ),
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            'Guru NIP: ${jadwal.guruNip}',
                                            style: TextStyle(
                                              fontSize: 12.5,
                                              color: isDark
                                                  ? Colors.white60
                                                  : Colors.grey[700],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }

  // Helper untuk mendapatkan indeks hari
  int _getHariIndex(String hari) {
    const hariList = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu'
    ];
    return hariList.indexOf(hari);
  }
}
