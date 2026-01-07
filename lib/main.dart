import 'package:first_app/diceRoller.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: GradientContainer(
          Color.fromARGB(255, 3, 53, 233),
          Color.fromARGB(255, 16, 100, 225),
          Color.fromARGB(255, 22, 129, 216),
          Color.fromARGB(255, 51, 144, 220),
        ),
      ),
    ),
  );
}

class GradientContainer extends StatelessWidget {
  //GradientContainer({key}) : super(key: key);
  const GradientContainer(
    this.color1,
    this.color2,
    this.color3,
    this.color4, {
    super.key,
  });
  final Color color1, color2, color3, color4;

  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2, color3, color4],
          begin: Alignment.topLeft,
          end: Alignment.topRight,
        ),
      ),
      child: Center(child: DiceRoller()),
    );
  }
}

class StyleText extends StatelessWidget {
  const StyleText(this.text, {super.key});
  final String text;
  @override
  Widget build(context) {
    return Text(text, style: TextStyle(color: Colors.white, fontSize: 28));
  }
}
