import 'package:flutter/material.dart';
import 'package:biodata/helpers/user_info.dart';
import 'package:biodata/ui/splash_screen.dart';
import 'package:biodata/ui/login_page.dart';
import 'package:biodata/ui/biodata_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Widget page = const SplashScreen();

  @override
  void initState() {
    super.initState();
    isLogin();
  }

  void isLogin() async {
    await Future.delayed(const Duration(seconds: 2)); // waktu splash

    var token = await UserInfo().getToken();

    setState(() {
      if (token != null) {
        page = const BiodataPage();
      } else {
        page = const LoginPage();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Biodata',
      debugShowCheckedModeBanner: false,
      home: page,
    );
  }
}
