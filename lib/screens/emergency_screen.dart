import 'package:flutter/material.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = [
      {"name": "Fire Department", "phone": "101"},
      {"name": "Police", "phone": "100"},
      {"name": "Ambulance", "phone": "108"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Emergency Contacts")),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.phone, color: Colors.red),
            title: Text(contacts[index]['name']!),
            subtitle: Text("Call: ${contacts[index]['phone']}"),
            trailing: const Icon(Icons.arrow_forward_ios),
          );
        },
      ),
    );
  }
}
