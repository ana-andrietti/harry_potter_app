import 'package:flutter/material.dart';

class StandardText extends StatelessWidget {
  const StandardText(
    this.text, {
    super.key,
    this.color,
    this.fontSize,
    this.maxLines,
  });

  final String text;
  final Color? color;
  final double? fontSize;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'HarryP',
        color: color ?? Theme.of(context).primaryColor,
        decoration: TextDecoration.none,
        fontSize: fontSize ?? 22,
        overflow: TextOverflow.ellipsis,
      ),
      maxLines: maxLines ?? 1,
    );
  }
}
