import 'package:biodata/ui/biodata_detail.dart';
import 'package:flutter/material.dart';
import 'package:biodata/helpers/user_info.dart';
import 'package:biodata/model/registrasi.dart';
import 'package:biodata/ui/login_page.dart';
import 'package:biodata/ui/biodata_form.dart';
import 'package:biodata/ui/biodata_page.dart';
import 'package:biodata/ui/registrasi_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  _MyAppState createState() => _MyAppState();

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }
}

class _MyAppState extends State<MyApp> {
  Widget page = const Center(child: CircularProgressIndicator());

  @override
  void initState() {
    super.initState();
    isLogin();
  }

  void isLogin() async {
    var token = await UserInfo().getToken();
    if (token != null) {
      setState(() {
        page = const BiodataPage();
      });
    } else {
      setState(() {
        page = const LoginPage();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Aplikasi Biodata',
      debugShowCheckedModeBanner: false,
      home: BiodataPage(),
    );
  }
}
