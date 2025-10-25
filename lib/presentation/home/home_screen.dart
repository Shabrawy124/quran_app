import 'package:flutter/material.dart';
import 'package:qraan_app/core/utils/assets_maneger.dart';
import 'package:qraan_app/core/utils/strings_maneger.dart';
import 'package:qraan_app/presentation/home/tabs/hadith_tab/hadith_screnn.dart';
import 'package:qraan_app/presentation/home/tabs/quran_tab/quran_screen.dart';
import 'package:qraan_app/presentation/home/tabs/radio_tab/radio_screen.dart';
import 'package:qraan_app/presentation/home/tabs/settings_tab/settings_screen.dart';
import 'package:qraan_app/presentation/home/tabs/tasbeh_tab/tasbeh_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Widget> Tabs = [
    QuranScreen(),
    HadithScrenn(),
    TasbehScreen(),
    RadioScreen(),
    SettingsScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
          image: DecorationImage(
        image: AssetImage(Assetsmaneger.backgroundlight),
        fit: BoxFit.fill,
      )),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            StringsManeger.apptitle,
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            currentIndex: selectedIndex,
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                  icon: Image.asset(
                    Assetsmaneger.iconquran,
                  ),
                  label: StringsManeger.quranlabel),
              BottomNavigationBarItem(
                  icon: Image.asset(
                    Assetsmaneger.iconhadeth,
                  ),
                  label: StringsManeger.hadithlabel),
              BottomNavigationBarItem(
                  icon: Image.asset(
                    Assetsmaneger.iconsebha,
                  ),
                  label: StringsManeger.sebhalabel),
              BottomNavigationBarItem(
                  icon: Icon(Icons.radio), label: StringsManeger.radiolabel),
              BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: StringsManeger.settingslabel),
            ]),
        body: Tabs[selectedIndex],
      ),
    );
  }
}
