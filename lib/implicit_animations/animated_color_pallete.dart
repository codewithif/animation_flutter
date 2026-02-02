import 'dart:math';

import 'package:flutter/material.dart';

class AnimatedColorPallete extends StatefulWidget {
  const AnimatedColorPallete({super.key});

  @override
  State<AnimatedColorPallete> createState() => _AnimatedColorPalleteState();
}

class _AnimatedColorPalleteState extends State<AnimatedColorPallete> {


  bool isContainerAnimated = false;
  bool isSlideAnimted = false;
  bool isStarFilled = false;
  int _currentStarRating = 0;
  bool isExpanded =false;
  late List<Color> colorPalette;
@override
  void initState() {
  colorPalette = generateRandomColors();
    super.initState();
  }
  List<Color> generateRandomColors({int count = 5}) {
    final random = Random();

    return List.generate(count, (_) {
      return Color.fromARGB(
        255,
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
    });
  }
  void regenerateColors() {
    setState(() {
      colorPalette = generateRandomColors();
    });
  }

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [

            AnimatedContainer(
              duration: Duration(seconds: 1),
              curve: Curves.easeInOut,
              height: isExpanded ? 150 : 100,
              width: isExpanded ? 150 : 100,
              decoration: BoxDecoration(
                color: isExpanded ? Colors.deepPurple : Colors.blueGrey,
                borderRadius: BorderRadius.circular(isExpanded ? 30 : 10),
              ),
              child: const FlutterLogo(),
            ),


            AnimatedContainer(
              duration: Duration(seconds: 2),
              curve: Curves.easeInOut,
              height: isContainerAnimated ? 150 : 100,
              margin: EdgeInsets.all(isContainerAnimated ? 20 : 10),
              padding: EdgeInsets.all(isContainerAnimated ? 20 : 10),
              width: isContainerAnimated ? 150 : 100,
              decoration: BoxDecoration(
                color: isContainerAnimated ? Color.fromARGB(255,  Random().nextInt(256),
                  Random().nextInt(256),
                  Random().nextInt(256),) : Color.fromARGB(255,  Random().nextInt(256),
                  Random().nextInt(256),
                  Random().nextInt(256),) ,
                borderRadius: BorderRadius.circular(
                  isContainerAnimated ? 30 : 10,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isContainerAnimated = !isContainerAnimated;
                });
              },
              child: Text("Animate Container"),
            ),
            Row(
              mainAxisAlignment: .center,
              spacing: 4,
              children: List.generate(5, (int index) {
                isStarFilled = index < _currentStarRating;
                return AnimatedScale(
                  scale: isStarFilled ? 1.5 : 1,
                  duration: Duration(seconds: 1),
                  curve: Curves.easeIn,
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        _currentStarRating = index + 1;
                      });
                    },
                    isSelected: isStarFilled,
                    icon: Icon(
                      isStarFilled ? Icons.star : Icons.star_border,
                      color: Colors.yellow,
                    ),
                  ),
                );
              }),
            ),
            Column(
              children: List.generate(colorPalette.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                  height: 50,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: colorPalette[index],
                    borderRadius: BorderRadius.circular(12),
                  ),
                );
              }),
            ),
      
            const SizedBox(height: 10),
      
            ElevatedButton(
              onPressed: regenerateColors,
              child: const Text("Generate New Colors 🎨"),
            ),
             ],
        ),
      ),
    );
  }
}
