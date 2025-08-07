import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';
import 'dart:developer';

class DisasterInfoScreen extends StatefulWidget {
  const DisasterInfoScreen({super.key});

  @override
  State<DisasterInfoScreen> createState() => _DisasterInfoScreenState();
}

class _DisasterInfoScreenState extends State<DisasterInfoScreen> {
  List<Map<String, dynamic>> alerts = [];
  String selectedDisaster = "Earthquake";
  bool isLoading = false;
  String? error;

  final String cycloneApiKey = 'YOUR_API_KEY';
  final String cycloneApiSecret = 'YOUR_API_SECRET';

  @override
  void initState() {
    super.initState();
    fetchEarthquakeData();
  }

  Future<void> fetchEarthquakeData() async {
    setState(() {
      isLoading = true;
      error = null;
    });
    const url = 'https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/all_day.geojson';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final features = data['features'] as List;

        setState(() {
          alerts = features.map<Map<String, dynamic>>((quake) {
            final props = quake['properties'];
            return {
              "type": "Earthquake",
              "location": props['place'] ?? 'Unknown',
              "level": "Mag ${props['mag']?.toStringAsFixed(1) ?? 'N/A'}",
              "icon": Icons.terrain,
              "color": Colors.orange,
              "details": props['url'] ?? '',
            };
          }).toList();
          selectedDisaster = "Earthquake";
        });
      } else {
        setState(() => error = 'Failed: ${response.statusCode}');
      }
    } catch (e) {
      setState(() => error = 'Error fetching earthquake data: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void showFloodData() {
    setState(() {
      alerts = [
        {
          "type": "Flood",
          "location": "Chennai",
          "level": "Severe",
          "icon": Icons.water_drop,
          "color": Colors.blue,
          "details": "Localized flooding reported in Chennai after heavy rainfall."
        }
      ];
      selectedDisaster = "Flood";
    });
  }

  Future<void> fetchCycloneData() async {
    setState(() {
      isLoading = true;
      error = null;
    });

    final url = 'https://storm.tidetech.org/v1/active';
    final credentials = base64Encode(utf8.encode('$cycloneApiKey:$cycloneApiSecret'));

    try {
      final resp = await http.get(
        Uri.parse(url),
        headers: {'Authorization': 'Basic $credentials'},
      );
      if (resp.statusCode == 200) {
        final storms = json.decode(resp.body)['storms'] as List;
        setState(() {
          alerts = storms.map((c) {
            return {
              "type": "Cyclone",
              "location": c['name'] ?? 'Unknown',
              "level": c['category'] ?? 'Uncategorized',
              "icon": Icons.waves,
              "color": Colors.red,
              "details": "ID: ${c['id']}"
            };
          }).toList();
          selectedDisaster = "Cyclone";
        });
      } else {
        setState(() => error = 'Cyclone data failed: ${resp.statusCode}');
      }
    } catch (e) {
      setState(() => error = 'Error: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void showAlertDetails(BuildContext context, Map<String, dynamic> alert) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(alert['type']),
        content: Text(
          "Location: ${alert['location']}\nLevel: ${alert['level']}\n\nDetails: ${alert['details'] ?? 'No additional info'}",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Disaster Alerts"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: fetchEarthquakeData,
                  child: const Text("Earthquakes"),
                ),
                ElevatedButton(
                  onPressed: showFloodData,
                  child: const Text("Floods"),
                ),
                ElevatedButton(
                  onPressed: fetchCycloneData,
                  child: const Text("Cyclones"),
                ),
              ],
            ),
          ),
          if (isLoading) const CircularProgressIndicator(),
          if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: alerts.length,
              itemBuilder: (context, index) {
                final alert = alerts[index];
                final Color? color = alert['color'] as Color?;
                final IconData? icon = alert['icon'] as IconData?;

                return Card(
                  color: color?.withOpacity(0.1) ?? Colors.grey.withOpacity(0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ListTile(
                    onTap: () => showAlertDetails(context, alert),
                    leading: CircleAvatar(
                      backgroundColor: color ?? Colors.grey,
                      child: Icon(icon, color: Colors.white),
                    ),
                    title: Text(
                      alert['type'] ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Location: ${alert['location']} • Level: ${alert['level']}",
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}