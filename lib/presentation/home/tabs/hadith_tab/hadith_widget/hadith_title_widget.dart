import 'package:flutter/material.dart';
import 'package:qraan_app/core/utils/routes_maneger.dart';
import 'package:qraan_app/presentation/home/tabs/hadith_tab/hadith_screnn.dart';

class HadithTitleWidget extends StatelessWidget {
  HadithTitleWidget({super.key, required this.hadith});

  HadithItem hadith;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          RoutesManeger.hadithdetailsroute,
          arguments: hadith,
        );
      },
      child: Container(
        alignment: Alignment.center,
        child: Text(
          hadith.title,
          style: Theme.of(context).textTheme.titleSmall,
        ),
      ),
    );
  }
}
