import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 34, 230, 220),
        ),
      ),
      home: const MyHomePage(title: 'Flutter layout demo'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            "https://images.pexels.com/photos/5683357/pexels-photo-5683357.jpeg",
            height: 240,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Oeschinen Lake Campground",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Kandersteg, Switzerland",
                        style: TextStyle(
                          color: Color.fromARGB(255, 102, 102, 102),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.star,
                  color: Color.fromARGB(255, 240, 183, 27),
                ),
                const SizedBox(width: 3),
                const Text("41"),
              ],
            ),
          ),
          const ButtonSection(),

          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              "Lake Oeschinen lies at the foot of the Bluemlisalp in the Bernese Alps. "
              "Situated 1,578 meters above sea level, it is one of the larger Alpine Lakes. "
              "A gondola ride from Kandersteg, followed by a half-hour walk through pastures "
              "and pine forest, leads you to the lake, which warms to 20 degrees Celsius in the summer. "
              "Activities enjoyed here include rowing, and riding the summer toboggan run.",
              softWrap: true,
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          ButtonWithText(icon: Icons.call, label: "CALL"),
          ButtonWithText(icon: Icons.near_me, label: "ROUTE"),
          ButtonWithText(icon: Icons.share, label: "SHARE"),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  final IconData icon;
  final String label;

  const ButtonWithText({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: const Color.fromARGB(255, 34, 230, 220)),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Color.fromARGB(255, 34, 230, 220)),
        ),
      ],
    );
  }
}
