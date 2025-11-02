import 'dart:math';
import 'package:flutter/material.dart';
import 'package:color_changer/gradient_color.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  Color currentColor = Colors.blue;

  void changeColor() {
    final random = Random();
    setState(() {
      currentColor = Color.fromARGB(
        255,
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final rgbText =
        "R: ${currentColor.red}  G: ${currentColor.green}  B: ${currentColor.blue}";

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: GradientContainer(
          color: currentColor,
          onColorChange: changeColor,
          rgbText: rgbText,
        ),
      ),
    );
  }
}
