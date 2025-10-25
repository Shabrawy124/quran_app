import 'package:flutter/material.dart';
import 'package:qraan_app/config/theme/my_theme.dart';
import 'package:qraan_app/core/utils/strings_maneger.dart';
import 'package:qraan_app/presentation/home/home_screen.dart';
import 'package:qraan_app/presentation/home/tabs/hadith_tab/hadith_details/hadith_details.dart';
import 'package:qraan_app/presentation/home/tabs/quran_tab/quran_title_widget/quran_details.dart';
import 'package:qraan_app/presentation/home/tabs/tasbeh_tab/tasbeh_screen.dart';
import 'package:qraan_app/presentation/splash/splash_screen.dart';

import '../core/utils/routes_maneger.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My App',
      routes: {
        RoutesManeger.homeroute: (context) => HomeScreen(),
        RoutesManeger.splashroute: (context) => SplashScreen(),
        RoutesManeger.tasbehroute: (context) => TasbehScreen(),
        RoutesManeger.qurandetailsroute: (context) => QuranDetails(),
        RoutesManeger.hadithdetailsroute: (context) => HadithDetails(),
      },
      initialRoute: RoutesManeger.splashroute,
      theme: MyTheme.lighttheme,
      darkTheme: MyTheme.darkeheme,
      themeMode: ThemeMode.light,
    );
  }
}
