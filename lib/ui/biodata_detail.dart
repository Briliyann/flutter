import 'package:flutter/material.dart';
import 'package:biodata/model/biodata.dart';
import 'package:biodata/ui/biodata_form.dart';
import 'package:intl/intl.dart';
import 'package:biodata/bloc/biodata_bloc.dart';
import 'package:flutter/services.dart';

class BiodataDetail extends StatefulWidget {
  final Biodata? biodata;

  const BiodataDetail({Key? key, this.biodata}) : super(key: key);

  @override
  _BiodataDetailState createState() => _BiodataDetailState();
}

class _BiodataDetailState extends State<BiodataDetail> {
  // Helper function untuk memformat tanggal
  String formatTanggal(DateTime? date) {
    if (date == null) return '-';
    // Gunakan format yang sama di UI utama
    return DateFormat('dd MMMM yyyy').format(date);
  }

  // Helper function untuk mendapatkan teks Jenis Kelamin
  String jenisKelaminText(JenisKelamin? jk) {
    if (jk == JenisKelamin.lakiLaki) return 'Laki-laki';
    if (jk == JenisKelamin.perempuan) return 'Perempuan';
    return '-';
  }

  // Widget kustom untuk menampilkan baris detail
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120, // Lebar tetap untuk label agar sejajar
            child: Text(
              '$label:',
              style: const TextStyle(
                  fontWeight: FontWeight.w600, // Label lebih tebal
                  fontSize: 15,
                  color: Colors.blueGrey),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.biodata == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Biodata')),
        body: const Center(child: Text('Data Biodata tidak ditemukan.')),
      );
    }

    // Perubahan: Mengubah tampilan AppBar
    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Detail Biodata', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 4,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Menggunakan Card untuk membungkus detail
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Judul di dalam Card
                    const Text(
                      'Informasi Personal',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue),
                    ),
                    const Divider(height: 25, thickness: 1),

                    // Menggunakan widget kustom untuk menampilkan data
                    _buildDetailRow('Nama', widget.biodata!.nama ?? '-'),
                    _buildDetailRow('Alamat', widget.biodata!.alamat ?? '-'),
                    _buildDetailRow(
                        'Tempat Lahir', widget.biodata!.tempatLahir ?? '-'),

                    _buildDetailRow(
                      'Tanggal Lahir',
                      widget.biodata!.tanggalLahir != null
                          ? formatTanggal(widget.biodata!.tanggalLahir)
                          : '-',
                    ),

                    _buildDetailRow(
                      'Jenis Kelamin',
                      jenisKelaminText(widget.biodata!.jenisKelamin),
                    ),

                    _buildDetailRow('No. Telp', widget.biodata!.noTelp ?? '-'),
                    _buildDetailRow('Email', widget.biodata!.email ?? '-'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
