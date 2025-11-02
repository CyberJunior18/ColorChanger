import 'package:flutter/material.dart';

class GradientContainer extends StatefulWidget {
  final Color color;
  final VoidCallback onColorChange;
  final String rgbText;

  const GradientContainer({
    super.key,
    required this.color,
    required this.onColorChange,
    required this.rgbText,
  });

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  int directionIndex = 0;

  final directionLabels = [
    "Vertical",
    "Diagonal",
    "Horizontal",
    "Reverse Diagonal",
  ];

  final directions = [
    [Alignment.topCenter, Alignment.bottomCenter],
    [Alignment.topLeft, Alignment.bottomRight],
    [Alignment.centerLeft, Alignment.centerRight],
    [Alignment.bottomLeft, Alignment.topRight],
  ];

  void changeDirection() {
    setState(() {
      directionIndex = (directionIndex - 1) % directions.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final begin = directions[directionIndex][0];
    final end = directions[directionIndex][1];
    final directionLabel = directionLabels[directionIndex];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: begin,
          end: end,
          colors: [widget.color, Colors.white, widget.color],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: widget.onColorChange,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.black26,
              ),
              child: const Text(
                'Change Color',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.rgbText,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: changeDirection,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.black26,
              ),
              child: const Text(
                'Change Direction',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Direction: $directionLabel",
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
