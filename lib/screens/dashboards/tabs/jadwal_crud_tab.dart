import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/jadwal_model.dart';
import '../../../models/guru_model.dart';
import '../../../notifiers/jadwal_notifier.dart';
import '../../../notifiers/guru_notifier.dart';

class JadwalCrudTab extends StatelessWidget {
  const JadwalCrudTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final jadwalNotifier = Provider.of<JadwalNotifier>(context);
    final guruNotifier = Provider.of<GuruNotifier>(context);

    final listJadwal = jadwalNotifier.listJadwal;
    final listGuru = guruNotifier.listGuru;

    // Kelompokkan jadwal berdasarkan hari
    final Map<String, List<JadwalModel>> jadwalPerHari = {};
    for (var j in listJadwal) {
      jadwalPerHari.putIfAbsent(j.hari, () => []);
      jadwalPerHari[j.hari]!.add(j);
    }

    final hariSorted = jadwalPerHari.keys.toList()
      ..sort((a, b) => _getHariIndex(a).compareTo(_getHariIndex(b)));

    return Stack(
      children: [
        // Background Gradient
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

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 14),

              // Section Header
              Container(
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
                child: Text(
                  "Kelola Jadwal Pelajaran",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // Empty State
              if (listJadwal.isEmpty)
                Expanded(
                  child: Center(
                    child: Text(
                      "Belum ada jadwal pelajaran.",
                      style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black87,
                        fontSize: 15,
                      ),
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: hariSorted.length,
                    itemBuilder: (ctx, index) {
                      final hari = hariSorted[index];
                      final jadwal = jadwalPerHari[hari]!;
                      jadwal.sort((a, b) => a.jamMulai.compareTo(b.jamMulai));

                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        decoration: BoxDecoration(
                          color:
                              isDark ? const Color(0xFF141522) : Colors.white,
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
                                horizontal: 22, vertical: 18),
                            childrenPadding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 16),
                            title: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.blue.withOpacity(0.15),
                                  ),
                                  child: const Icon(
                                    Icons.calendar_today_rounded,
                                    color: Colors.blue,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Text(
                                  "Hari $hari",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color:
                                        isDark ? Colors.white : Colors.black87,
                                  ),
                                )
                              ],
                            ),
                            children: jadwal.map((item) {
                              final guru = guruNotifier
                                      .getGuruByNip(item.guruNip)
                                      ?.nama ??
                                  "Guru Tidak Ditemukan";

                              return Container(
                                margin: const EdgeInsets.only(bottom: 14),
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: isDark
                                      ? Colors.white.withOpacity(0.06)
                                      : const Color.fromARGB(
                                          255, 255, 255, 255),
                                  border: Border.all(
                                    color: isDark
                                        ? Colors.white.withOpacity(0.5)
                                        : const Color.fromARGB(195, 33, 32, 32)
                                            .withOpacity(0.4),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: isDark
                                          ? Colors.black.withOpacity(0.02)
                                          : Colors.black.withOpacity(0.15),
                                      blurRadius: 12,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.withOpacity(0.15),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.menu_book_rounded,
                                        color: Colors.blue,
                                        size: 24,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "${item.mataPelajaran} (${item.kelas})",
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color: isDark
                                                  ? Colors.white
                                                  : Colors.black87,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            "${item.jamMulai} - ${item.jamSelesai}",
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: isDark
                                                  ? Colors.white70
                                                  : Colors.grey[700],
                                            ),
                                          ),
                                          Text(
                                            "Guru: $guru",
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: isDark
                                                  ? Colors.white70
                                                  : Colors.grey[700],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit,
                                              color: Colors.orange),
                                          onPressed: () => _showForm(
                                              context, item, listGuru),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete,
                                              color: Colors.red),
                                          onPressed: () =>
                                              _confirmDelete(context, item),
                                        ),
                                      ],
                                    )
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
            ],
          ),
        ),

        Positioned(
          bottom: 20,
          right: 20,
          child: FloatingActionButton(
            onPressed: () => _showForm(context, null, listGuru),
            backgroundColor: Colors.blue,
            elevation: 6,
            child: const Icon(Icons.add, size: 28),
          ),
        ),
      ],
    );
  }

  int _getHariIndex(String hari) {
    const list = [
      "Senin",
      "Selasa",
      "Rabu",
      "Kamis",
      "Jumat",
      "Sabtu",
      "Minggu"
    ];
    return list.indexOf(hari);
  }

  // ---- Form Input / Edit ----
  void _showForm(
  BuildContext context,
  JadwalModel? edit,
  List<GuruModel> listGuru,
) {
  if (listGuru.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Tambahkan data Guru terlebih dahulu!")),
    );
    return;
  }

  final isEdit = edit != null;
  final isDark = Theme.of(context).brightness == Brightness.dark;

  final hariOpts = ["Senin", "Selasa", "Rabu", "Kamis", "Jumat", "Sabtu"];

  String hari = edit?.hari ?? hariOpts.first;
  String? guruNip = edit?.guruNip;

  final mapel = TextEditingController(text: edit?.mataPelajaran ?? "");
  final kelas = TextEditingController(text: edit?.kelas ?? "");
  final mulai = TextEditingController(text: edit?.jamMulai ?? "07:30");
  final selesai = TextEditingController(text: edit?.jamSelesai ?? "09:00");

  final guruOps =
      listGuru.map((g) => "${g.nama} (${g.nip})").toList();

  String? display = isEdit
      ? guruOps.firstWhere(
          (x) => x.contains(edit!.guruNip),
          orElse: () => "NIP: ${edit.guruNip}",
        )
      : null;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent, // WAJIB
    builder: (context) {
      return Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E2130) : Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withOpacity(0.4)
                  : Colors.black.withOpacity(0.08),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
          child: StatefulBuilder(
            builder: (ctx, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TITLE (SAMA PERSIS)
                    Text(
                      isEdit ? "Edit Jadwal" : "Tambah Jadwal Baru",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // HARI
                    _inputFieldDropdown(
                      label: "Hari",
                      value: hari,
                      items: hariOpts,
                      onChanged: (v) => setState(() => hari = v!),
                    ),
                    const SizedBox(height: 14),

                    // JAM MULAI / SELESAI
                    Row(
                      children: [
                        Expanded(child: _inputField("Jam Mulai", mulai)),
                        const SizedBox(width: 12),
                        Expanded(child: _inputField("Jam Selesai", selesai)),
                      ],
                    ),
                    const SizedBox(height: 14),

                    _inputField("Mata Pelajaran", mapel),
                    const SizedBox(height: 14),

                    _inputField("Kelas (ex: X-IPA)", kelas),
                    const SizedBox(height: 14),

                    // DROPDOWN GURU
                    _inputFieldDropdown(
                      label: "Guru Pengampu",
                      value: display,
                      items: guruOps,
                      onChanged: (v) {
                        final nip =
                            RegExp(r'\(([^)]+)\)').firstMatch(v!)?.group(1);
                        setState(() {
                          display = v;
                          guruNip = nip;
                        });
                      },
                    ),

                    const SizedBox(height: 24),

                    // BUTTON SAMA DENGAN PENGUMUMAN
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          if (mapel.text.isEmpty || guruNip == null) return;

                          final notifier =
                              Provider.of<JadwalNotifier>(context,
                                  listen: false);

                          if (isEdit) {
                            edit!.hari = hari;
                            edit.jamMulai = mulai.text;
                            edit.jamSelesai = selesai.text;
                            edit.mataPelajaran = mapel.text;
                            edit.guruNip = guruNip!;
                            edit.kelas = kelas.text;

                            notifier.saveJadwal(edit);
                          } else {
                            notifier.saveJadwal(
                              JadwalModel(
                                hari: hari,
                                jamMulai: mulai.text,
                                jamSelesai: selesai.text,
                                mataPelajaran: mapel.text,
                                guruNip: guruNip!,
                                kelas: kelas.text,
                              ),
                            );
                          }

                          Navigator.pop(context);
                        },
                        child: Text(
                          isEdit ? "Simpan Perubahan" : "Tambah Jadwal",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              );
            },
          ),
        ),
      );
    },
  );
}

// INPUT FIELD — disamakan persis dengan kode sederhana
Widget _inputField(
  String label,
  TextEditingController controller, {
  int maxLines = 1,
}) {
  return TextField(
    controller: controller,
    maxLines: maxLines,
    decoration: InputDecoration(
      label: Text(label),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}

// DROPDOWN — juga dibuat sama persis secara style
Widget _inputFieldDropdown({
  required String label,
  required String? value,
  required List<String> items,
  required Function(String?) onChanged,
}) {
  return DropdownButtonFormField(
    value: value,
    decoration: InputDecoration(
      label: Text(label),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    items: items
        .map((x) => DropdownMenuItem(
              value: x,
              child: Text(x),
            ))
        .toList(),
    onChanged: onChanged,
  );
}


  // ---- DELETE ----
  void _confirmDelete(BuildContext context, JadwalModel jadwal) {
    final cs = Theme.of(context).colorScheme;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Hapus Jadwal", style: TextStyle(color: cs.onSurface)),
        content: Text(
          "Hapus jadwal ${jadwal.mataPelajaran} (${jadwal.kelas})?",
          style: TextStyle(color: cs.onSurface.withOpacity(0.8)),
        ),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Hapus"),
            onPressed: () {
              Provider.of<JadwalNotifier>(context, listen: false)
                  .deleteJadwal(jadwal);
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }
}
