import 'dart:async';

import 'package:flutter/material.dart';
import 'package:biodata/ui/login_page.dart';

import '../config/constanta.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<StatefulWidget> createState() => SplashScreenPageState();
}

class SplashScreenPageState extends State<SplashScreen> {
  int _counter = 10;
  late Timer _timer;

  Future<void> cekTimer() async {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      setState(() {
        if (_counter > 0) {
          _counter--;
        } else {
          _timer.cancel();
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const LoginPage()));
        }
      });
    });
  }

  @override
  void initState() {
    cekTimer();
    super.initState();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("$LOCAL_IMAGE/bg.jpg"), fit: BoxFit.cover)),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(
              image: AssetImage("images/logo.png"),
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Text(
              "Aplikasi",
              style: TextStyle(
                  fontSize: 30,
                  color: Colors.black,
                  fontStyle: FontStyle.normal,
                  shadows: [
                    BoxShadow(
                        offset: Offset(1, 1),
                        color: Colors.redAccent,
                        spreadRadius: 1,
                        blurRadius: 1)
                  ]),
            ),
            Text(
              "Biodata",
              style: TextStyle(fontSize: 22, color: Colors.black, shadows: [
                BoxShadow(
                    offset: Offset(1, 1),
                    color: Colors.redAccent,
                    spreadRadius: 1,
                    blurRadius: 1)
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
