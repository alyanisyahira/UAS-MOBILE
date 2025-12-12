import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../notifiers/pengumuman_notifier.dart';

class PengumumanViewTab extends StatelessWidget {
  final bool isUserAdmin;

  const PengumumanViewTab({super.key, required this.isUserAdmin});

  @override
  Widget build(BuildContext context) {
    final notifier = Provider.of<PengumumanNotifier>(context);
    final listPengumuman = notifier.listPengumuman;

    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    // Reset badge indikator pengumuman baru
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (notifier.hasNewAnnouncement) {
        notifier.markAnnouncementsAsSeen();
      }
    });

    return Stack(
      children: [
        // Background gradient ringan (mirip JadwalCrudTab)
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

          // APPBAR KARTU (disamakan gaya dengan tab Jadwal)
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
                      "Daftar Pengumuman",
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

          // BODY
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: listPengumuman.isEmpty
                ? Center(
                    child: Text(
                      'Belum ada pengumuman.',
                      style: TextStyle(
                        fontSize: 14,
                        color:
                            (isDark ? Colors.white70 : Colors.black87).withOpacity(0.8),
                      ),
                    ),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(top: 8, bottom: 24),
                    itemCount: listPengumuman.length,
                    itemBuilder: (context, index) {
                      final p = listPengumuman[index];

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
                          data: theme.copyWith(
                            dividerColor: Colors.transparent,
                          ),
                          child: ExpansionTile(
                            tilePadding: const EdgeInsets.symmetric(
                                horizontal: 22, vertical: 16),
                            childrenPadding: const EdgeInsets.fromLTRB(
                                22, 0, 22, 16),
                            iconColor: cs.primary,
                            collapsedIconColor:
                                isDark ? Colors.white70 : Colors.grey[700],

                            // HEADER TILE (ikon bulat + judul + tanggal)
                            title: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(11),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.15),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.campaign_rounded,
                                    color: Colors.redAccent,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.judul,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: isDark
                                              ? Colors.white
                                              : Colors.black87,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        DateFormat('dd MMMM yyyy, HH:mm')
                                            .format(p.tanggal),
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isDark
                                              ? Colors.white70
                                              : Colors.grey[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            // DETAIL
                            children: [
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  p.isi,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isDark
                                        ? Colors.white.withOpacity(0.9)
                                        : Colors.black87,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              if (isUserAdmin)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    TextButton.icon(
                                      icon: const Icon(
                                        Icons.delete_outline_rounded,
                                        color: Colors.redAccent,
                                      ),
                                      label: const Text(
                                        "Hapus",
                                        style: TextStyle(
                                          color: Colors.redAccent,
                                        ),
                                      ),
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.redAccent,
                                      ),
                                      onPressed: () =>
                                          _confirmDelete(context, p.key),
                                    ),
                                  ],
                                ),
                            ],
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

  // POPUP KONFIRMASI HAPUS (logika sama, hanya dirapikan sedikit)
  void _confirmDelete(BuildContext context, dynamic key) {
    final notifier = Provider.of<PengumumanNotifier>(context, listen: false);
    final pengumumanToDelete =
        notifier.listPengumuman.firstWhere((p) => p.key == key);

    showDialog(
      context: context,
      builder: (context) {
        final theme = Theme.of(context);
        final isDark = theme.brightness == Brightness.dark;

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          backgroundColor:
              isDark ? const Color(0xFF1E2130) : theme.colorScheme.surface,
          title: Text(
            'Hapus Pengumuman',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          content: Text(
            'Anda yakin ingin menghapus pengumuman "${pengumumanToDelete.judul}"?',
            style: TextStyle(
              color: theme.colorScheme.onSurface.withOpacity(0.85),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                notifier.deletePengumuman(pengumumanToDelete);
                Navigator.pop(context);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }
}
