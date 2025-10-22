class ApiUrl {
  static const String baseUrl = 'http://localhost/biodata-api/public';

  // Endpoint untuk autentikasi
  static const String registrasi = baseUrl + '/registrasi';
  static const String login = baseUrl + '/login';

  // Endpoint untuk biodata
  static const String listBiodata = baseUrl + '/biodata';
  static const String createBiodata = baseUrl + '/biodata';

  static String updateBiodata(int id) {
    return baseUrl + '/biodata/ubah/' + id.toString();
  }

  static String showBiodata(int id) {
    return baseUrl + '/biodata/' + id.toString();
  }

  static String deleteBiodata(int id) {
    return baseUrl + '/biodata/' + id.toString();
  }

  static String editBiodata(int id) {
    return baseUrl + '/biodata/' + id.toString();
  }
}
