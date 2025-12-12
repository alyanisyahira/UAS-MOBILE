import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../models/guru_model.dart';
import '../../../../notifiers/guru_notifier.dart';

class GuruCrudTab extends StatelessWidget {
  const GuruCrudTab({super.key});

  @override
  Widget build(BuildContext context) {
    final guruNotifier = Provider.of<GuruNotifier>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        // ================= BACKGROUND GRADIENT =================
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

        // ================= MAIN CONTENT =================
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 14),

              // ---------- Section Header ----------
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
                  "Kelola Data Guru",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // ---------- Empty State ----------
              if (guruNotifier.listGuru.isEmpty)
                Expanded(
                  child: Center(
                    child: Text(
                      "Belum ada data guru.",
                      style: TextStyle(
                        color: isDark ? Colors.white70 : const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 15,
                      ),
                    ),
                  ),
                )
              else
                // ---------- List Guru ----------
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: guruNotifier.listGuru.length,
                    itemBuilder: (context, index) {
                      final guru = guruNotifier.listGuru[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF141522)
                              : const Color.fromARGB(255, 255, 255, 255),
                          borderRadius: BorderRadius.circular(16),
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
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withOpacity(0.6)
                                : const Color.fromARGB(195, 33, 32, 32)
                                    .withOpacity(0.6),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          child: Row(
                            children: [
                              // ======= Avatar Huruf =======
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.school,
                                  color: Colors.blue,
                                  size: 26,
                                ),
                              ),
                              const SizedBox(width: 14),

                              // ======= Data Guru =======
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      guru.nama,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: isDark
                                            ? Colors.white
                                            : Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "NIP: ${guru.nip}\nMapel: ${guru.mataPelajaran}",
                                      style: TextStyle(
                                        fontSize: 13,
                                        height: 1.3,
                                        color: isDark
                                            ? Colors.white70
                                            : Colors.grey[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // ======= Tombol Aksi =======
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.edit,
                                      color: Colors.orange,
                                    ),
                                    onPressed: () => _showGuruForm(context, guru),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onPressed: () => _confirmDelete(context, guru),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),

        // =============== FLOATING ACTION BUTTON ===============
        Positioned(
          bottom: 20,
          right: 20,
          child: FloatingActionButton(
            onPressed: () => _showGuruForm(context),
            backgroundColor: Colors.blue,
            elevation: 6,
            child: const Icon(Icons.person_add, size: 28),
          ),
        ),
      ],
    );
  }

  // ============================================================
  //                    FORM INPUT / EDIT
  // ============================================================
  void _showGuruForm(BuildContext context, [GuruModel? guruEdit]) {
    final isEdit = guruEdit != null;

    final nipCtrl = TextEditingController(text: guruEdit?.nip ?? '');
    final namaCtrl = TextEditingController(text: guruEdit?.nama ?? '');
    final mapelCtrl = TextEditingController(text: guruEdit?.mataPelajaran ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;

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
            border: Border.all(
              color: isDark
                  ? Colors.white.withOpacity(0.12)
                  : Colors.black.withOpacity(0.06),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black.withOpacity(0.4)
                    : Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 6),
              ),
            ],
          ),

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isEdit ? "Edit Data Guru" : "Tambah Guru Baru",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),

                const SizedBox(height: 16),

                _inputField("NIP", nipCtrl, enabled: !isEdit),
                const SizedBox(height: 12),

                _inputField("Nama Guru", namaCtrl),
                const SizedBox(height: 12),

                _inputField("Mata Pelajaran", mapelCtrl),
                const SizedBox(height: 20),

                // BUTTON SAVE
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: () {
                      if (nipCtrl.text.isEmpty || namaCtrl.text.isEmpty) {
                        return;
                      }

                      final notifier =
                          Provider.of<GuruNotifier>(context, listen: false);

                      if (isEdit) {
                        guruEdit!.nama = namaCtrl.text;
                        guruEdit.mataPelajaran = mapelCtrl.text;
                        notifier.saveGuru(guruEdit);
                      } else {
                        final guruBaru = GuruModel(
                          nip: nipCtrl.text,
                          nama: namaCtrl.text,
                          mataPelajaran: mapelCtrl.text,
                        );
                        notifier.saveGuru(guruBaru);
                      }

                      Navigator.pop(context);
                    },
                    child: Text(
                      isEdit ? "Simpan Perubahan" : "Tambah Guru",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }

  // ============================================================
  //                    INPUT FIELD WIDGET
  // ============================================================
  Widget _inputField(
    String label,
    TextEditingController controller, {
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(
        label: Text(label),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ============================================================
  //                        DELETE
  // ============================================================
  void _confirmDelete(BuildContext context, GuruModel guru) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Data"),
        content: Text("Yakin ingin menghapus data guru ${guru.nama}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Provider.of<GuruNotifier>(context, listen: false)
                  .deleteGuru(guru);
              Navigator.pop(context);
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }
}
