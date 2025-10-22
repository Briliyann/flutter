import 'package:flutter/material.dart';
import 'package:biodata/model/biodata.dart';
import 'package:biodata/ui/biodata_form.dart';
import 'package:biodata/bloc/biodata_bloc.dart';

class BiodataPage extends StatefulWidget {
  const BiodataPage({super.key});

  @override
  State<BiodataPage> createState() => _BiodataPageState();
}

class _BiodataPageState extends State<BiodataPage> {
  List<Biodata> listBiodata = [];

  @override
  void initState() {
    super.initState();
    getBiodata();
  }

  Future<void> getBiodata() async {
    listBiodata = await BiodataBloc.getBiodata();
    setState(() {});
  }

  void deleteBiodata(int id) async {
    bool success = await BiodataBloc.deleteBiodata(id: id);
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data berhasil dihapus')),
      );
      getBiodata();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menghapus data')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Biodata'),
        backgroundColor: Colors.blueAccent,
      ),
      body: RefreshIndicator(
        onRefresh: getBiodata,
        child: ListView.builder(
          itemCount: listBiodata.length,
          itemBuilder: (context, index) {
            Biodata data = listBiodata[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                title: Text(data.nama ?? ''),
                subtitle: Text('Alamat: ${data.alamat}\n'
                    'Tempat Lahir: ${data.tempatLahir}\n'
                    'Tanggal Lahir: ${data.tanggalLahir}\n'
                    'Jenis Kelamin: ${data.jenisKelamin}\n'
                    'Telp: ${data.noTelp}\n'
                    'Email: ${data.email}'),
                isThreeLine: true,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BiodataForm(biodata: data),
                          ),
                        );
                        getBiodata();
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteBiodata(data.id!),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const BiodataForm()),
          );
          getBiodata();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
