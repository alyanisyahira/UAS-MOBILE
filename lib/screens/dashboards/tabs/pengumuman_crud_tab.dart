import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/pengumuman_model.dart';
import '../../../notifiers/pengumuman_notifier.dart';
import '../../widgets/custom_snackbar.dart';

class PengumumanCrudTab extends StatelessWidget {
  const PengumumanCrudTab({super.key});

  @override
  Widget build(BuildContext context) {
    final notif = Provider.of<PengumumanNotifier>(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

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

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 14),

              // SECTION HEADER (SAMA DENGAN JADWAL)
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
                  "Kelola Pengumuman",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ),

              const SizedBox(height: 14),

              if (notif.listPengumuman.isEmpty)
                Expanded(
                  child: Center(
                    child: Text(
                      "Belum ada pengumuman.",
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
                    itemCount: notif.listPengumuman.length,
                    itemBuilder: (context, index) {
                      final peng = notif.listPengumuman[index];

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
                                  ? Colors.black.withOpacity(0.03)
                                  : Colors.black.withOpacity(0.39),
                              blurRadius: 18,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 18),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Icon bulat (sama seperti jadwal)
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.campaign_rounded,
                                  color: Colors.blue,
                                  size: 24,
                                ),
                              ),

                              const SizedBox(width: 12),

                              // TEXT KONTEN
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      peng.judul,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: isDark
                                            ? Colors.white
                                            : Colors.black87,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text(
                                      peng.isi,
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

                              // BUTTON ICON
                              Column(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit,
                                        color: Colors.orange),
                                    onPressed: () =>
                                        _showForm(context, pengEdit: peng),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () =>
                                        _deleteConfirm(context, peng),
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

        // FAB (SAMA SEPERTI JADWAL)
        Positioned(
          bottom: 20,
          right: 20,
          child: FloatingActionButton(
            onPressed: () => _showForm(context),
            backgroundColor: Colors.blue,
            elevation: 6,
            child: const Icon(Icons.add, size: 28),
          ),
        ),
      ],
    );
  }

  // ========================= FORM =============================
  void _showForm(BuildContext context, {PengumumanModel? pengEdit}) {
    final isEdit = pengEdit != null;

    final judulC = TextEditingController(text: pengEdit?.judul ?? '');
    final isiC = TextEditingController(text: pengEdit?.isi ?? '');

    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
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
            padding:
                const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isEdit ? "Edit Pengumuman" : "Buat Pengumuman Baru",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),

                const SizedBox(height: 20),

                _inputField("Judul Pengumuman", judulC),
                const SizedBox(height: 14),

                _inputField("Isi Pengumuman", isiC, maxLines: 5),
                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {
                      if (judulC.text.isEmpty || isiC.text.isEmpty) return;

                      final notifier =
                          Provider.of<PengumumanNotifier>(context,
                              listen: false);

                      if (isEdit) {
                        pengEdit!.judul = judulC.text;
                        pengEdit.isi = isiC.text;
                        notifier.savePengumuman(pengEdit);
                      } else {
                        final baru = PengumumanModel(
                          judul: judulC.text,
                          isi: isiC.text,
                          tanggal: DateTime.now(),
                          dibuatOleh: "Admin",
                        );
                        notifier.savePengumuman(baru);
                      }

                      Navigator.pop(context);
                      CustomSnackBar.show(
                          context,
                          isEdit
                              ? "Pengumuman diperbarui!"
                              : "Pengumuman berhasil dibuat!");
                    },
                    child: Text(
                      isEdit ? "Simpan Perubahan" : "Publikasikan",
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

  Widget _inputField(String label, TextEditingController c,
      {int maxLines = 1}) {
    return TextField(
      controller: c,
      maxLines: maxLines,
      decoration: InputDecoration(
        label: Text(label),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ========================= DELETE ===========================
  void _deleteConfirm(BuildContext context, PengumumanModel peng) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Pengumuman"),
        content: Text("Yakin ingin menghapus \"${peng.judul}\"?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Provider.of<PengumumanNotifier>(context, listen: false)
                  .deletePengumuman(peng);
              Navigator.pop(context);
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }
}
