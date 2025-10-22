import 'package:intl/intl.dart';
import 'package:biodata/model/biodata.dart';
import 'package:biodata/helpers/api.dart';
import 'package:biodata/helpers/api_url.dart';
import 'dart:convert';

class BiodataBloc {
  // GET
  static Future<List<Biodata>> getBiodata() async {
    String apiUrl = ApiUrl.listBiodata;
    var response = await Api().get(apiUrl);
    var jsonObj = json.decode(response.body);

    List<dynamic> listBiodata =
        jsonObj is List ? jsonObj : (jsonObj['data'] ?? []);

    return listBiodata.map((e) => Biodata.fromJson(e)).toList();
  }

  // ADD
  static Future<bool> addBiodata({required Biodata biodata}) async {
    String apiUrl = ApiUrl.createBiodata;

    /// ✅ Gunakan `toJson()` agar tanggal_lahir dikonversi otomatis ke String
    var body = biodata.toJson();

    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);

    return jsonObj != null;
  }

  // UPDATE
  static Future<bool> updateBiodata({required Biodata biodata}) async {
    String apiUrl = ApiUrl.updateBiodata(biodata.id!);

    /// ✅ Gunakan juga `toJson()` di sini
    var body = biodata.toJson();

    var response = await Api().put(apiUrl, body);
    var jsonObj = json.decode(response.body);

    return jsonObj != null;
  }

  // DELETE
  static Future<bool> deleteBiodata({required int id}) async {
    String apiUrl = ApiUrl.deleteBiodata(id);
    var response = await Api().delete(apiUrl);
    var jsonObj = json.decode(response.body);
    return jsonObj != null;
  }

  static Future<bool> editBiodata({required int id}) async {
    String apiUrl = ApiUrl.editBiodata(id);
    var response = await Api().delete(apiUrl);
    var jsonObj = json.decode(response.body);
    return jsonObj != null;
  }
}
