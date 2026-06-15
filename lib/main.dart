import 'package:flutter/material.dart';

void main() {a
  runApp(const ColorApp());
}

class ColorApp extends StatelessWidget {
  const ColorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Favorite Color App',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomeScreen(),
    );
  }
}

// Screen 1 - StatelessWidget
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Selection App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.palette,
              size: 100,
              color: Colors.green,
            ),
            const SizedBox(height: 20),
            const Text(
              'Choose Your Favorite Color',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Start'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ColorScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Screen 2 - StatefulWidget
class ColorScreen extends StatefulWidget {
  const ColorScreen({super.key});

  @override
  State<ColorScreen> createState() => _ColorScreenState();
}

class _ColorScreenState extends State<ColorScreen> {
  String selectedColor = "No Color Selected";
  Color displayColor = Colors.grey;

  void changeColor(String colorName, Color colorValue) {
    setState(() {
      selectedColor = colorName;
      displayColor = colorValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Color Screen'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 150,
              width: 150,
              color: displayColor,
            ),
            const SizedBox(height: 20),
            Text(
              selectedColor,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () =>
                  changeColor("Red", Colors.red),
              child: const Text("Red"),
            ),
            ElevatedButton(
              onPressed: () =>
                  changeColor("Blue", Colors.blue),
              child: const Text("Blue"),
            ),
            ElevatedButton(
              onPressed: () =>
                  changeColor("Green", Colors.green),
              child: const Text("Green"),
            ),
          ],
        ),
      ),
    );
  }
}
