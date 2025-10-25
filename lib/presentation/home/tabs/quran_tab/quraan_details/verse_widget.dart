import 'package:flutter/material.dart';

class VerseWidget extends StatelessWidget {
  String versitem;

  VerseWidget({super.key, required this.versitem});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Text(
        versitem,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleSmall,
      ),
    );
  }
}
