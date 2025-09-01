import 'package:flutter/material.dart';

class StandardText extends StatelessWidget {
  const StandardText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontFamily: 'HarryP', color: Colors.black,
        decoration: TextDecoration.none,
      ),
    );
  }
}
