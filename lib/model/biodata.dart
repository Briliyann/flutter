enum JenisKelamin { lakiLaki, perempuan }

class Biodata {
  int? id;
  String? nama;
  String? alamat;
  String? tempatLahir;
  DateTime? tanggalLahir;
  JenisKelamin? jenisKelamin;
  String? noTelp;
  String? email;

  Biodata({
    this.id,
    this.nama,
    this.alamat,
    this.tempatLahir,
    this.tanggalLahir,
    this.jenisKelamin,
    this.noTelp,
    this.email,
  });

  // 🔹 Convert JSON ke objek Biodata
  factory Biodata.fromJson(Map<String, dynamic> json) {
    // Parsing jenis kelamin agar konsisten
    JenisKelamin? jk;
    if (json['jenis_kelamin'] != null) {
      String jkString = json['jenis_kelamin'].toString().toLowerCase();
      jk = jkString.contains('laki')
          ? JenisKelamin.lakiLaki
          : JenisKelamin.perempuan;
    }

    // Parsing tanggal lahir dari string ke DateTime
    DateTime? tgl;
    if (json['tanggal_lahir'] != null && json['tanggal_lahir'] != '') {
      try {
        tgl = DateTime.parse(json['tanggal_lahir']);
      } catch (_) {
        tgl = null;
      }
    }

    return Biodata(
      id: json['id'] != null ? int.tryParse(json['id'].toString()) : null,
      nama: json['nama'],
      alamat: json['alamat'],
      tempatLahir: json['tempat_lahir'],
      tanggalLahir: tgl,
      jenisKelamin: jk,
      noTelp: json['no_telp'],
      email: json['email'],
    );
  }

  // 🔹 Convert objek Biodata ke JSON (untuk POST / PUT)
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "nama": nama,
      "alamat": alamat,
      "tempat_lahir": tempatLahir,
      "tanggal_lahir": tanggalLahir != null
          ? tanggalLahir!.toIso8601String().substring(0, 10)
          : null,
      "jenis_kelamin":
          jenisKelamin == JenisKelamin.lakiLaki ? "Laki-laki" : "Perempuan",
      "no_telp": noTelp,
      "email": email,
    };
  }

  // 🔹 Getter untuk menampilkan jenis kelamin sebagai string yang ramah-pengguna
  String get jenisKelaminString {
    if (jenisKelamin == null) return 'Tidak diketahui';
    return jenisKelamin == JenisKelamin.lakiLaki ? 'Laki-laki' : 'Perempuan';
  }

  // 🔹 Untuk debugging / print data
  @override
  String toString() {
    return "Biodata(id: $id, nama: $nama, alamat: $alamat, tempat_lahir: $tempatLahir, tanggal_lahir: $tanggalLahir, jenis_kelamin: $jenisKelaminString, no_telp: $noTelp, email: $email)";
  }
}
