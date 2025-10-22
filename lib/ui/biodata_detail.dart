import 'package:flutter/material.dart';
import 'package:biodata/model/biodata.dart';
import 'package:biodata/ui/biodata_form.dart';
import 'package:intl/intl.dart';

class BiodataDetail extends StatefulWidget {
  final Biodata? biodata;

  const BiodataDetail({Key? key, this.biodata}) : super(key: key);

  @override
  _BiodataDetailState createState() => _BiodataDetailState();
}

class _BiodataDetailState extends State<BiodataDetail> {
  String formatTanggal(DateTime? date) {
    if (date == null) return '-';
    return DateFormat('dd MMMM yyyy').format(date);
  }

  String jenisKelaminText(JenisKelamin? jk) {
    if (jk == JenisKelamin.lakiLaki) return 'Laki-laki';
    if (jk == JenisKelamin.perempuan) return 'Perempuan';
    return '-';
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd-MM-yyyy');

    return Scaffold(
      appBar: AppBar(title: Text('Detail Biodata')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${widget.biodata!.nama}'),
            Text('Alamat: ${widget.biodata!.alamat}'),
            Text('Tempat Lahir: ${widget.biodata!.tempatLahir}'),
            Text(
                'Tanggal Lahir: ${dateFormat.format(widget.biodata!.tanggalLahir!)}'),
            Text(
                'Jenis Kelamin: ${widget.biodata!.jenisKelamin == JenisKelamin.lakiLaki ? "Laki-laki" : "Perempuan"}'),
            Text('No. Telp: ${widget.biodata!.noTelp}'),
            Text('Email: ${widget.biodata!.email}'),
          ],
        ),
      ),
    );
  }

  Widget _tombolHapusEdit() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        OutlinedButton(
          child: const Text("EDIT"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BiodataForm(biodata: widget.biodata!),
              ),
            );
          },
        ),
        const SizedBox(width: 10),
        OutlinedButton(
          child: const Text("DELETE"),
          onPressed: () => confirmHapus(),
        ),
      ],
    );
  }

  void confirmHapus() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: const Text("Yakin ingin menghapus data ini?"),
        actions: [
          OutlinedButton(
            child: const Text("Ya"),
            onPressed: () {
              // TODO: tambahkan fungsi hapus dari BiodataBloc.deleteBiodata()
              Navigator.pop(context);
            },
          ),
          OutlinedButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }
}
