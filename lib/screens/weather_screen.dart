import 'package:flutter/material.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather & Actions")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ListTile(
                leading: const Icon(Icons.wb_sunny, color: Colors.orange, size: 40),
                title: const Text("Partly Cloudy"),
                subtitle: const Text("28°C • Feels like 30°C"),
                trailing: const Text("Today"),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Take Action:\n• Drop\n• Cover\n• Hold On",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.left,
            )
          ],
        ),
      ),
    );
  }
}
