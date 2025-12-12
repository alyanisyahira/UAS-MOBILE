import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/siswa_model.dart';
import '../../../models/nilai_model.dart';
import '../../../notifiers/auth_notifier.dart';
import '../../../notifiers/guru_notifier.dart';
import '../../../notifiers/siswa_notifier.dart';
import '../../../notifiers/nilai_notifier.dart';
import '../../widgets/custom_snackbar.dart';

class InputNilaiTab extends StatefulWidget {
  const InputNilaiTab({super.key});

  @override
  State<InputNilaiTab> createState() => _InputNilaiTabState();
}

class _InputNilaiTabState extends State<InputNilaiTab> {
  SiswaModel? _selectedSiswa;
  String? _selectedMapel;
  String _selectedSemester = 'Ganjil 2024/2025';

  final TextEditingController _tugasController = TextEditingController();
  final TextEditingController _utsController = TextEditingController();
  final TextEditingController _uasController = TextEditingController();

  final List<String> semesterOptions = [
    'Ganjil 2024/2025',
    'Genap 2024/2025',
    'Ganjil 2025/2026',
  ];

  @override
  void initState() {
    super.initState();
    final authNotifier = Provider.of<AuthNotifier>(context, listen: false);
    final guruNotifier = Provider.of<GuruNotifier>(context, listen: false);
    final guru = guruNotifier.getGuruByNip(authNotifier.userIdKey);

    _selectedMapel = guru?.mataPelajaran;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadExistingNilai();
    });
  }

  void _loadExistingNilai() {
    if (_selectedSiswa == null || _selectedMapel == null) return;

    final nilaiNotifier = Provider.of<NilaiNotifier>(context, listen: false);
    final existingNilai = _findExistingNilai(nilaiNotifier.listNilai);

    if (existingNilai != null) {
      _tugasController.text = existingNilai.nilaiTugas.toString();
      _utsController.text = existingNilai.nilaiUTS.toString();
      _uasController.text = existingNilai.nilaiUAS.toString();
    } else {
      _tugasController.clear();
      _utsController.clear();
      _uasController.clear();
    }
  }

  void _submitNilai() async {
    if (_selectedSiswa == null || _selectedMapel == null) {
      CustomSnackBar.show(
        context,
        'Pilih Siswa dan Mata Pelajaran terlebih dahulu.',
        color: Colors.orange,
      );
      return;
    }

    final tugas = int.tryParse(_tugasController.text) ?? 0;
    final uts = int.tryParse(_utsController.text) ?? 0;
    final uas = int.tryParse(_uasController.text) ?? 0;

    if (tugas < 0 ||
        uts < 0 ||
        uas < 0 ||
        tugas > 100 ||
        uts > 100 ||
        uas > 100) {
      CustomSnackBar.show(
        context,
        'Nilai harus antara 0 dan 100.',
        color: Colors.red,
      );
      return;
    }

    final nilaiNotifier = Provider.of<NilaiNotifier>(context, listen: false);
    final existingNilai = _findExistingNilai(nilaiNotifier.listNilai);

    final nilaiToSave = existingNilai ??
        NilaiModel(
          nis: _selectedSiswa!.nis,
          mataPelajaran: _selectedMapel!,
          nilaiTugas: 0,
          nilaiUTS: 0,
          nilaiUAS: 0,
          nilaiAkhir: 0.0,
          predikat: '',
          semester: _selectedSemester,
        );

    await nilaiNotifier.saveNilai(
      nilai: nilaiToSave,
      tugas: tugas,
      uts: uts,
      uas: uas,
      semester: _selectedSemester,
    );

    CustomSnackBar.show(
      context,
      'Nilai ${_selectedSiswa!.nama} untuk $_selectedMapel berhasil disimpan.',
    );

    setState(() {});
  }

  NilaiModel? _findExistingNilai(List<NilaiModel> list) {
    if (_selectedSiswa == null || _selectedMapel == null) return null;

    for (final n in list) {
      if (n.nis == _selectedSiswa!.nis &&
          n.mataPelajaran == _selectedMapel &&
          n.semester == _selectedSemester) {
        return n;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final siswaNotifier = Provider.of<SiswaNotifier>(context);
    final guruNotifier = Provider.of<GuruNotifier>(context);
    final authNotifier = Provider.of<AuthNotifier>(context);
    final nilaiNotifier = Provider.of<NilaiNotifier>(context);

    final guru = guruNotifier.getGuruByNip(authNotifier.userIdKey);
    final mapelDiajar = guru?.mataPelajaran;

    final listSiswa = siswaNotifier.listSiswa;
    final siswaByNis = {for (final s in listSiswa) s.nis: s};

    final filteredNilai = nilaiNotifier.listNilai.where((n) {
      if (mapelDiajar == null) return false;
      return n.mataPelajaran == mapelDiajar && n.semester == _selectedSemester;
    }).toList();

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
                      'Input Nilai',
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

          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 650),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionCard(
                      context: context,
                      title: "Pilih Semester",
                      icon: Icons.event_note_rounded,
                      child: _buildDropdownSemester(),
                    ),

                    const SizedBox(height: 14),

                    _sectionCard(
                      context: context,
                      title: "Pilih Siswa",
                      icon: Icons.person_search_rounded,
                      child: _buildDropdownSiswa(listSiswa),
                    ),

                    const SizedBox(height: 14),

                    if (mapelDiajar != null)
                      _sectionCard(
                        context: context,
                        title: "Mata Pelajaran",
                        icon: Icons.menu_book_rounded,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 4, bottom: 8, top: 6),
                          child: Text(
                            mapelDiajar,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: cs.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                    const SizedBox(height: 14),

                    _sectionCard(
                      context: context,
                      title: "Input Nilai",
                      icon: Icons.score_rounded,
                      child: Column(
                        children: [
                          _buildNilaiField(
                            context,
                            'Nilai Tugas (30%)',
                            _tugasController,
                            'Tugas',
                          ),
                          const SizedBox(height: 12),
                          _buildNilaiField(
                            context,
                            'Nilai UTS (30%)',
                            _utsController,
                            'UTS',
                          ),
                          const SizedBox(height: 12),
                          _buildNilaiField(
                            context,
                            'Nilai UAS (40%)',
                            _uasController,
                            'UAS',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _submitNilai,
                        icon: const Icon(Icons.save_rounded),
                        label: const Text("Simpan Nilai"),
                        style: FilledButton.styleFrom(
                          backgroundColor: cs.primary,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    Text(
                      "Daftar Nilai Siswa",
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 10),

                    if (filteredNilai.isEmpty)
                      Text(
                        "Belum ada nilai untuk mata pelajaran dan semester ini.",
                        style: TextStyle(
                          color: isDark ? Colors.white70 : Colors.black87,
                          fontSize: 13,
                        ),
                      )
                    else
                      Column(
                        children: filteredNilai.map((n) {
                          final siswa = siswaByNis[n.nis];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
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
                                  blurRadius: 16,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                              leading: CircleAvatar(
                                backgroundColor: cs.primary.withOpacity(0.15),
                                child: Icon(
                                  Icons.person_rounded,
                                  color: cs.primary,
                                ),
                              ),
                              title: Text(
                                siswa?.nama ?? 'Nama tidak ditemukan',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: isDark
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  "Tugas: ${n.nilaiTugas}   •   UTS: ${n.nilaiUTS}   •   UAS: ${n.nilaiUAS}\n"
                                  "Nilai Akhir: ${n.nilaiAkhir.toStringAsFixed(2)}   •   Predikat: ${n.predikat}",
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    height: 1.3,
                                    color: isDark
                                        ? Colors.white70
                                        : Colors.grey[800],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // =======================================================================
  // COMPONENTS UI (diseragamkan)
  // =======================================================================

  Widget _sectionCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF141522) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.6)
              : const Color.fromARGB(195, 33, 32, 32).withOpacity(0.4),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.03)
                : Colors.black.withOpacity(0.18),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: cs.primary.withOpacity(0.15),
                ),
                child: Icon(
                  icon,
                  size: 20,
                  color: cs.primary,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildDropdownSemester() {
    return DropdownButtonFormField<String>(
      value: _selectedSemester,
      decoration: _inputDecoration("Pilih Semester"),
      items: semesterOptions.map((value) {
        return DropdownMenuItem(value: value, child: Text(value));
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _selectedSemester = value;
            _loadExistingNilai();
          });
        }
      },
    );
  }

  Widget _buildDropdownSiswa(List<SiswaModel> siswaList) {
    return DropdownButtonFormField<SiswaModel>(
      isExpanded: true,
      value: _selectedSiswa,
      decoration: _inputDecoration("Siswa"),
      items: siswaList.map((siswa) {
        return DropdownMenuItem(
          value: siswa,
          child: Text('${siswa.nama} (${siswa.nis}) - ${siswa.kelas}'),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedSiswa = value;
          _loadExistingNilai();
        });
      },
    );
  }

  InputDecoration _inputDecoration(String label) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
        fontSize: 13,
        color: isDark ? Colors.white70 : Colors.grey[700],
      ),
      filled: true,
      fillColor: isDark ? const Color(0xFF1E2130) : const Color(0xFFF7F7F7),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: isDark
              ? Colors.white.withOpacity(0.08)
              : cs.outline.withOpacity(0.3),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: isDark
              ? Colors.white.withOpacity(0.1)
              : cs.outline.withOpacity(0.3),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: cs.primary,
          width: 1.4,
        ),
      ),
    );
  }

  Widget _buildNilaiField(
    BuildContext context,
    String label,
    TextEditingController controller,
    String hint,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: TextStyle(
        fontSize: 14,
        color: isDark ? Colors.white : Colors.black87,
      ),
      decoration: _inputDecoration(label).copyWith(
        hintText: hint,
        hintStyle: TextStyle(
          color: isDark ? Colors.white54 : Colors.grey[500],
          fontSize: 13,
        ),
        suffixIcon: const Padding(
          padding: EdgeInsets.only(right: 8),
          child: Icon(Icons.score_rounded, size: 20),
        ),
        suffixIconConstraints: const BoxConstraints(
          minHeight: 32,
          minWidth: 32,
        ),
      ),
    );
  }
}
