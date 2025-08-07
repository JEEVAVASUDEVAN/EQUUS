import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

void main() {
  runApp(const SampleApp());
}

class SampleApp extends StatelessWidget {
  const SampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Disaster Map',
      debugShowCheckedModeBanner: false,
      home: const MapScreen(),
    );
  }
}

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Disaster Map Viewer')),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(20.5937, 78.9629), // Center of India
          initialZoom: 3.5,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
            subdomains: const ['a', 'b', 'c'],
          ),
          MarkerLayer(
            markers: [
              // Earthquake - Tokyo
              Marker(
                point: LatLng(35.6895, 139.6917),
                width: 80,
                height: 80,
                child: const Icon(
                  Icons.terrain,
                  color: Colors.orange,
                  size: 40,
                ),
              ),

              // Flood - Venice
              Marker(
                point: LatLng(45.4408, 12.3155),
                width: 80,
                height: 80,
                child: const Icon(
                  Icons.water_drop,
                  color: Colors.blue,
                  size: 40,
                ),
              ),

              // Cyclone - Miami
              Marker(
                point: LatLng(25.7617, -80.1918),
                width: 80,
                height: 80,
                child: const Icon(
                  Icons.waves,
                  color: Colors.red,
                  size: 40,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}