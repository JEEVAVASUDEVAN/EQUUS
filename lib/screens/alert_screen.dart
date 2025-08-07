import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';

class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() => _AlertScreenState();
}

class _AlertScreenState extends State<AlertScreen> {
  String alertTitle = '';
  String alertArea = '';
  String alertMessage = '';
  bool loading = true;

  @override
 @override
void initState() {
  super.initState();
  setState(() {
    alertTitle = "Test Alert";
    alertArea = "Test Area";
    alertMessage = "This is a test alert message.";
    loading = false;
  });
}

  Future<void> fetchAlert() async {
    try {
     final response = await http.get(Uri.parse('http://localhost:58437/sample_alert.xml')); // replace with real CAP XML URL

      if (response.statusCode == 200) {
        final document = XmlDocument.parse(response.body);
        final info = document.findAllElements('info').first;

        setState(() {
          alertTitle =
              info.findElements('headline').first.text.trim();
          alertArea = info
              .findElements('area')
              .first
              .findElements('areaDesc')
              .first
              .text
              .trim();
          alertMessage =
              info.findElements('description').first.text.trim();
          loading = false;
        });
      } else {
        throw Exception('Failed to load alert');
      }
    } catch (e) {
      setState(() {
        loading = false;
        alertTitle = 'Error loading alert';
        alertMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Disaster Alert')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        alertTitle,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text("Location: $alertArea",
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black54)),
                      const Divider(),
                      Text(alertMessage,
                          style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
