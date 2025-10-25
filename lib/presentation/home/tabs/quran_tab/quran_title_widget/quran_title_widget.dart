import 'package:flutter/material.dart';
import 'package:qraan_app/core/utils/colors_manegar.dart';
import 'package:qraan_app/core/utils/routes_maneger.dart';

class QuranTitleWidget extends StatelessWidget {
  QuranTitleWidget(
      {super.key,
      required this.suratitle,
      required this.numofverses,
      required this.index});

  String suratitle;
  String numofverses;
  int index;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, RoutesManeger.qurandetailsroute,
              arguments: SuraArgs(index: index, suraname: suratitle));
        },
        child: Row(
          textDirection: TextDirection.rtl,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: Text(suratitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall),
            ),
            const Expanded(
                child: VerticalDivider(
              width: 2,
              thickness: 3,
              color: ColorsManegar.goldcolor,
            )),
            Expanded(
              child: Text(numofverses,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall),
            ),
          ],
        ),
      ),
    );
  }
}

class SuraArgs {
  String suraname;
  int index;

  SuraArgs({required this.index, required this.suraname});
}
