import 'package:flutter/material.dart';
import 'package:qraan_app/core/utils/strings_maneger.dart';

class HadithHeaderName extends StatelessWidget {
  const HadithHeaderName({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: Border.symmetric(
              horizontal:
                  BorderSide(width: 2, color: Theme.of(context).dividerColor))),
      child: Text(
        StringsManeger.ahadithTitle,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}
