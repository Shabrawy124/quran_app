import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qraan_app/core/utils/assets_maneger.dart';
import 'package:qraan_app/presentation/home/tabs/quran_tab/quraan_details/verse_widget.dart';
import 'package:qraan_app/presentation/home/tabs/quran_tab/quran_title_widget/quran_title_widget.dart';

class QuranDetails extends StatefulWidget {
  QuranDetails({super.key});

  @override
  State<QuranDetails> createState() => _QuranDetailsState();
}

class _QuranDetailsState extends State<QuranDetails> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    SuraArgs args = ModalRoute.of(context)?.settings.arguments as SuraArgs;
    if (verses.isEmpty) readFiles(args.index);
    return Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage(Assetsmaneger.backgroundlight))),
        child: Scaffold(
          appBar: AppBar(
            title: Text(args.suraname),
          ),
          body: verses.isEmpty
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : Card(
                  child: ListView.builder(
                    itemBuilder: (context, index) => VerseWidget(
                      versitem: verses[index],
                    ),
                    itemCount: verses.length,
                  ),
                ),
        ));
  }

  void readFiles(int index) async {
    // String filecontent  ;
    // rootBundle.loadString('assets/files/${index+1}.txt').then((data){
    //   filecontent = data;
    // });
    String filecontent =
        await rootBundle.loadString('assets/files/${index + 1}.txt');
    List<String> fileline = filecontent.split('\n');
    verses = fileline;
    setState(() {});
  }
}
