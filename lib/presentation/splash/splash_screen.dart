import 'package:flutter/material.dart';
import 'package:qraan_app/core/utils/assets_maneger.dart';
import 'package:qraan_app/core/utils/routes_maneger.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(
      Duration(seconds: 2),
      () {
        Navigator.pushReplacementNamed(context, RoutesManeger.homeroute);
      },
    );
    return Scaffold(
      body: Image.asset(
        Assetsmaneger.splashscreenlight,
        height: double.infinity,
        width: double.infinity,
        fit: BoxFit.fill,
      ),
    );
  }
}
