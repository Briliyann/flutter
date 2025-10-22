import 'package:flutter/material.dart';
import 'package:biodata/bloc/biodata_bloc.dart';
import 'package:biodata/model/biodata.dart';
import 'package:intl/intl.dart';

class BiodataForm extends StatefulWidget {
  final Biodata? biodata;
  const BiodataForm({super.key, this.biodata});

  @override
  State<BiodataForm> createState() => _BiodataFormState();
}

class _BiodataFormState extends State<BiodataForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController namaCtrl = TextEditingController();
  final TextEditingController alamatCtrl = TextEditingController();
  final TextEditingController tempatLahirCtrl = TextEditingController();
  final TextEditingController tanggalLahirCtrl = TextEditingController();
  final TextEditingController noTelpCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();

  DateTime? selectedDate;
  JenisKelamin? selectedJenisKelamin;

  @override
  void initState() {
    super.initState();
    if (widget.biodata != null) {
      namaCtrl.text = widget.biodata!.nama ?? '';
      alamatCtrl.text = widget.biodata!.alamat ?? '';
      tempatLahirCtrl.text = widget.biodata!.tempatLahir ?? '';
      selectedDate = widget.biodata!.tanggalLahir;
      tanggalLahirCtrl.text = selectedDate != null
          ? DateFormat('yyyy-MM-dd').format(selectedDate!)
          : '';
      selectedJenisKelamin = widget.biodata!.jenisKelamin;
      noTelpCtrl.text = widget.biodata!.noTelp ?? '';
      emailCtrl.text = widget.biodata!.email ?? '';
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        tanggalLahirCtrl.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  void saveData() async {
    if (_formKey.currentState!.validate()) {
      Biodata biodata = Biodata(
        id: widget.biodata?.id,
        nama: namaCtrl.text,
        alamat: alamatCtrl.text,
        tempatLahir: tempatLahirCtrl.text,
        tanggalLahir: selectedDate,
        jenisKelamin: selectedJenisKelamin,
        noTelp: noTelpCtrl.text,
        email: emailCtrl.text,
      );

      if (widget.biodata == null) {
        await BiodataBloc.addBiodata(biodata: biodata);
      } else {
        await BiodataBloc.updateBiodata(biodata: biodata);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.biodata == null ? 'Tambah Biodata' : 'Edit Biodata'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: namaCtrl,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: alamatCtrl,
                decoration: const InputDecoration(labelText: 'Alamat'),
                validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: tempatLahirCtrl,
                decoration: const InputDecoration(labelText: 'Tempat Lahir'),
                validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: tanggalLahirCtrl,
                readOnly: true,
                onTap: () => _selectDate(context),
                decoration: const InputDecoration(labelText: 'Tanggal Lahir'),
                validator: (value) => value!.isEmpty ? 'Wajib diisi' : null,
              ),
              DropdownButtonFormField<JenisKelamin>(
                value: selectedJenisKelamin,
                decoration: const InputDecoration(labelText: 'Jenis Kelamin'),
                items: const [
                  DropdownMenuItem(
                    value: JenisKelamin.lakiLaki,
                    child: Text('Laki-laki'),
                  ),
                  DropdownMenuItem(
                    value: JenisKelamin.perempuan,
                    child: Text('Perempuan'),
                  ),
                ],
                onChanged: (value) => setState(() {
                  selectedJenisKelamin = value;
                }),
                validator: (value) => value == null ? 'Wajib dipilih' : null,
              ),
              TextFormField(
                controller: noTelpCtrl,
                decoration: const InputDecoration(labelText: 'No Telepon'),
              ),
              TextFormField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent),
                onPressed: saveData,
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
