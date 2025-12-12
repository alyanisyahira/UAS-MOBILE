import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../../../../notifiers/auth_notifier.dart';
import '../../../../notifiers/nilai_notifier.dart';
import '../../../../notifiers/siswa_notifier.dart';
import '../../../../models/nilai_model.dart';
import '../../../../models/siswa_model.dart';
import 'package:sistem_akademik_sekolah/screens/widgets/custom_snackbar.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class RaporSiswaTab extends StatelessWidget {
  const RaporSiswaTab({super.key});

  @override
  Widget build(BuildContext context) {
    final authNotifier = Provider.of<AuthNotifier>(context);
    final nilaiNotifier = Provider.of<NilaiNotifier>(context);
    final siswaNotifier = Provider.of<SiswaNotifier>(context);

    final siswaNis = authNotifier.userIdKey;
    final raporData = nilaiNotifier.getRaporByNis(siswaNis);
    final siswa = siswaNotifier.getSiswaByNis(siswaNis);

    if (siswa == null) {
      return const Center(child: Text('Data siswa tidak ditemukan.'));
    }

    // Group rapor per semester
    final Map<String, List<NilaiModel>> raporPerSemester = {};
    for (var nilai in raporData) {
      raporPerSemester.putIfAbsent(nilai.semester, () => []);
      raporPerSemester[nilai.semester]!.add(nilai);
    }
    final List<String> semesterSorted = raporPerSemester.keys.toList()..sort();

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
                    color:
                        isDark ? Colors.white.withOpacity(0.06) : Colors.white,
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
                      'Rapor ${siswa.nama} (${siswa.kelas})',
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
          body: raporData.isEmpty
              ? Center(
                  child: Text(
                    'Belum ada data nilai rapor yang tersedia.',
                    style: TextStyle(
                      color: isDark ? Colors.white70 : Colors.black87,
                      fontSize: 14,
                    ),
                  ),
                )
              : ListView(
                  physics: const BouncingScrollPhysics(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  children: semesterSorted.map((semester) {
                    final nilaiList = raporPerSemester[semester]!;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16, top: 10),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF141522) : Colors.white,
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
                      child: Column(
                        children: [
                          ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 10),
                            leading: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: cs.primary.withOpacity(0.15),
                              ),
                              child: Icon(
                                Icons.school_rounded,
                                color: cs.primary,
                                size: 22,
                              ),
                            ),
                            title: Text(
                              'Semester $semester',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                            subtitle: Text(
                              'Ringkasan nilai dan rapor siswa',
                              style: TextStyle(
                                fontSize: 12,
                                color:
                                    isDark ? Colors.white70 : Colors.grey[700],
                              ),
                            ),
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'download') {
                                  _downloadPdfReport(
                                    context,
                                    siswa,
                                    semester,
                                    nilaiList,
                                  );
                                } else if (value == 'share') {
                                  _generatePdfReport(
                                    context,
                                    siswa,
                                    semester,
                                    nilaiList,
                                  );
                                }
                              },
                              itemBuilder: (BuildContext context) => const [
                                PopupMenuItem(
                                  value: 'download',
                                  child: Row(
                                    children: [
                                      Icon(Icons.download, size: 20),
                                      SizedBox(width: 8),
                                      Text('Unduh PDF'),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'share',
                                  child: Row(
                                    children: [
                                      Icon(Icons.share, size: 20),
                                      SizedBox(width: 8),
                                      Text('Bagikan PDF'),
                                    ],
                                  ),
                                ),
                              ],
                              icon: const Icon(
                                // gunakan 'icon:' bukan 'child: IconButton(...)'
                                Icons.picture_as_pdf_rounded,
                                color: Colors.red,
                              ),
                              tooltip: 'Ekspor ke PDF',
                            ),
                          ),

                          // Grafik nilai
                          _buildNilaiChart(nilaiList),

                          const Divider(height: 1),

                          // Tabel nilai
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 8),
                            child: _buildNilaiTable(context, nilaiList),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
        ),
      ],
    );
  }

  // --- WIDGET GRAFIK ---

  Widget _buildNilaiChart(List<NilaiModel> nilaiList) {
    if (nilaiList.isEmpty) return const SizedBox.shrink();

    final List<BarChartGroupData> barGroups = [];

    nilaiList.sort((a, b) => a.mataPelajaran.compareTo(b.mataPelajaran));

    for (int i = 0; i < nilaiList.length; i++) {
      final nilai = nilaiList[i];
      barGroups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: nilai.nilaiAkhir,
              color: _getPredikatColor(nilai.predikat),
              width: 15,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Grafik Nilai Akhir',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 100,
                barGroups: barGroups,
                titlesData: FlTitlesData(
                  show: true,
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        final String mapel =
                            nilaiList[value.toInt()].mataPelajaran;
                        return SideTitleWidget(
                          axisSide: meta.axisSide,
                          angle: -1.0,
                          child: Text(
                            mapel,
                            style: const TextStyle(fontSize: 10),
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 25,
                      reservedSize: 30,
                    ),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.grey.shade300,
                      strokeWidth: 1,
                    );
                  },
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: const Color(0xff37434d),
                    width: 1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- TABEL NILAI ---

  Widget _buildNilaiTable(BuildContext context, List<NilaiModel> nilaiList) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 12,
        horizontalMargin: 10,
        headingRowColor: MaterialStateProperty.resolveWith(
          (states) => Theme.of(context).brightness == Brightness.dark
              ? Colors.white.withOpacity(0.04)
              : Colors.grey[100],
        ),
        columns: const [
          DataColumn(
            label: Text(
              'Mata Pelajaran',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          DataColumn(
            label: Text(
              'Tugas (30%)',
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          DataColumn(
            label: Text(
              'UTS (30%)',
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          DataColumn(
            label: Text(
              'UAS (40%)',
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          DataColumn(
            label: Text(
              'Nilai Akhir',
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          DataColumn(
            label: Text(
              'Predikat',
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ],
        rows: nilaiList.map((nilai) {
          return DataRow(
            cells: [
              DataCell(Text(nilai.mataPelajaran)),
              DataCell(Center(child: Text(nilai.nilaiTugas.toString()))),
              DataCell(Center(child: Text(nilai.nilaiUTS.toString()))),
              DataCell(Center(child: Text(nilai.nilaiUAS.toString()))),
              DataCell(Center(child: Text(nilai.nilaiAkhir.toString()))),
              DataCell(
                Center(
                  child: Text(
                    nilai.predikat,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: _getPredikatColor(nilai.predikat),
                    ),
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Color _getPredikatColor(String predikat) {
    switch (predikat) {
      case 'A':
        return Colors.green.shade700;
      case 'B':
        return Colors.blue.shade700;
      case 'C':
        return Colors.orange.shade700;
      case 'D':
        return Colors.red.shade700;
      default:
        return Colors.grey;
    }
  }

  // --- GENERATE PDF DATA ---

  pw.Document _buildPdfDocument(
    SiswaModel siswa,
    String semester,
    List<NilaiModel> nilaiList,
  ) {
    final dateFormatter = DateFormat('dd MMMM yyyy');

    final pdf = pw.Document();

    final headers = [
      'Mata Pelajaran',
      'Tugas (30%)',
      'UTS (30%)',
      'UAS (40%)',
      'Nilai Akhir',
      'Predikat'
    ];

    final data = nilaiList
        .map(
          (nilai) => <dynamic>[
            nilai.mataPelajaran,
            nilai.nilaiTugas.toString(),
            nilai.nilaiUTS.toString(),
            nilai.nilaiUAS.toString(),
            nilai.nilaiAkhir.toStringAsFixed(2),
            nilai.predikat,
          ],
        )
        .toList();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(
                child: pw.Text(
                  'LAPORAN HASIL BELAJAR SISWA (RAPOR)',
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              pw.SizedBox(height: 4),
              pw.Center(
                child: pw.Text(
                  'SEMESTER $semester',
                  style: pw.TextStyle(
                    fontWeight: pw.FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ),
              pw.SizedBox(height: 20),

              // Data siswa
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('Nama Siswa: ${siswa.nama}',
                          style: const pw.TextStyle(fontSize: 11)),
                      pw.SizedBox(height: 4),
                      pw.Text('NIS: ${siswa.nis}',
                          style: const pw.TextStyle(fontSize: 11)),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                          'Kelas/Jurusan: ${siswa.kelas} / ${siswa.jurusan}',
                          style: const pw.TextStyle(fontSize: 11)),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        'Tahun Ajaran: ${semester.substring(semester.indexOf(' '))}',
                        style: const pw.TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ],
              ),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 12),
                child: pw.Divider(),
              ),

              // Tabel nilai
              pw.Text(
                'Daftar Nilai Akademik:',
                style:
                    pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12),
              ),
              pw.SizedBox(height: 8),
              pw.Table.fromTextArray(
                headers: headers,
                data: data,
                border: pw.TableBorder.all(width: 0.5),
                headerStyle: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 10,
                  color: PdfColors.white,
                ),
                headerDecoration:
                    const pw.BoxDecoration(color: PdfColors.blue700),
                cellStyle: const pw.TextStyle(fontSize: 10),
                cellHeight: 28,
                cellAlignments: {
                  0: pw.Alignment.centerLeft,
                  1: pw.Alignment.center,
                  2: pw.Alignment.center,
                  3: pw.Alignment.center,
                  4: pw.Alignment.center,
                  5: pw.Alignment.center,
                },
              ),
              pw.SizedBox(height: 20),

              // Keterangan
              pw.Text(
                'Keterangan Predikat:',
                style:
                    pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                'A = 85 - 100,  B = 75 - 84,  C = 65 - 74,  D = < 65',
                style: const pw.TextStyle(fontSize: 10),
              ),

              pw.Spacer(),

              // Tanda tangan
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Column(
                  children: [
                    pw.Text(
                      'Jakarta, ${dateFormatter.format(DateTime.now())}',
                      style: const pw.TextStyle(fontSize: 11),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      'Wali Kelas / Kepala Sekolah',
                      style: const pw.TextStyle(fontSize: 11),
                    ),
                    pw.SizedBox(height: 40),
                    pw.Text(
                      '(.........................................)',
                      style: const pw.TextStyle(
                        fontSize: 11,
                        decoration: pw.TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf;
  }

  // --- DOWNLOAD PDF ---

  Future<void> _downloadPdfReport(
    BuildContext context,
    SiswaModel siswa,
    String semester,
    List<NilaiModel> nilaiList,
  ) async {
    try {
      if (!context.mounted) return;

      CustomSnackBar.show(
        context,
        'Mempersiapkan unduhan rapor PDF...',
        color: Colors.blue,
        icon: Icons.download,
      );

      final pdf = _buildPdfDocument(siswa, semester, nilaiList);
      final bytes = await pdf.save();

      // Nama file aman (tanpa / dan spasi)
      final safeSemester = semester.replaceAll('/', '-').replaceAll(' ', '_');
      final fileName = 'Rapor_${siswa.nis}_$safeSemester.pdf';

      // Dialog save di semua platform yang didukung
      await FileSaver.instance.saveFile(
        name: fileName,
        bytes: bytes,
        ext: 'pdf',
        mimeType: MimeType.pdf,
      );

      if (!context.mounted) return;

      CustomSnackBar.show(
        context,
        kIsWeb
            ? 'Rapor PDF berhasil diunduh (cek folder Download / lokasi yang dipilih browser).'
            : 'Rapor PDF berhasil disimpan (cek folder yang Anda pilih / default device).',
        color: Colors.green,
        icon: Icons.check_circle,
      );
    } catch (e) {
      if (!context.mounted) return;

      CustomSnackBar.show(
        context,
        'Error: Gagal menyimpan PDF. ${e.toString()}',
        color: Colors.red,
        icon: Icons.error,
      );
    }
  }

  Future<void> _generatePdfReport(
    BuildContext context,
    SiswaModel siswa,
    String semester,
    List<NilaiModel> nilaiList,
  ) async {
    try {
      if (!context.mounted) return;

      CustomSnackBar.show(
        context,
        'Mempersiapkan rapor PDF untuk dibagikan...',
        color: Colors.blue,
        icon: Icons.download,
      );

      final pdf = _buildPdfDocument(siswa, semester, nilaiList);
      final bytes = await pdf.save();

      final safeSemester = semester.replaceAll('/', '-').replaceAll(' ', '_');

      await Printing.sharePdf(
        bytes: bytes,
        filename: 'Rapor_${siswa.nis}_$safeSemester.pdf',
      );

      if (!context.mounted) return;

      CustomSnackBar.show(
        context,
        'Rapor PDF siap untuk dibagikan.',
        color: Colors.green,
        icon: Icons.check_circle,
      );
    } catch (e) {
      if (!context.mounted) return;

      CustomSnackBar.show(
        context,
        'Error: Gagal membuat PDF. ${e.toString()}',
        color: Colors.red,
        icon: Icons.error,
      );

      debugPrint('Error generating PDF: $e');
    }
  }
}
