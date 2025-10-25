import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qraan_app/core/utils/assets_maneger.dart';
import 'package:qraan_app/presentation/home/tabs/hadith_tab/hadith_widget/hadith_header_name.dart';
import 'package:qraan_app/presentation/home/tabs/hadith_tab/hadith_widget/hadith_title_widget.dart';

class HadithScrenn extends StatefulWidget {
  HadithScrenn({super.key});

  @override
  State<HadithScrenn> createState() => _HadithScrennState();
}

class _HadithScrennState extends State<HadithScrenn> {
  List<HadithItem> allHadithList = [];

  @override
  Widget build(BuildContext context) {
    if (allHadithList.isEmpty) readhadithfile();
    return Container(
      child: Column(
        children: [
          Expanded(
            flex: 1,
            child: Image.asset(Assetsmaneger.hadethheadlogo),
          ),
          HadithHeaderName(),
          Expanded(
            flex: 2,
            child: ListView.separated(
              separatorBuilder: (context, index) => Container(
                margin: EdgeInsets.symmetric(horizontal: 40),
                color: Theme.of(context).dividerColor,
                height: 2,
              ),
              itemBuilder: (context, index) =>
                  HadithTitleWidget(hadith: allHadithList[index]),
              itemCount: allHadithList.length,
            ),
          )
        ],
      ),
    );
  }

  void readhadithfile() async {
    String filecontent =
        await rootBundle.loadString('assets/files/ahadeth.txt');
    List<String> hadithItemList = filecontent.split('#');
    for (var hadith in hadithItemList) {
      List<String> hadithLine = hadith.trim().split('\n');
      String title = hadithLine[0];
      hadithLine.removeAt(0);
      String content = hadithLine.join('\n');
      HadithItem hadithItem = HadithItem(title: title, content: content);
      allHadithList.add(hadithItem);
    }
    setState(() {});
  }
}

class HadithItem {
  String title;
  String content;

  HadithItem({required this.title, required this.content});
}
